From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripe-atlas-software-probe: init at 5120
Date: Sun, 11 Jan 2026 10:17:49 +0000
Message-ID: <462627.c3734357873@nixpkgs.nixlore.dev>
In-Reply-To: <462627@nixpkgs.nixlore.dev>
References: <462627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462627#issuecomment-3734357873
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{
  description = "RIPE Atlas Software Probe Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      supportedSystems = [ "x86_64-linux" "aarch64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
      pkgsFor = system: nixpkgs.legacyPackages.${system};
    in
    {
      packages = forAllSystems (system:
        let
          pkgs = pkgsFor system;
        in
        {
          default = pkgs.stdenv.mkDerivation (finalAttrs: {
            pname = "ripe-atlas-software-probe";
            version = "5120";

            src = pkgs.fetchFromGitHub {
              owner = "ripe-ncc";
              repo = finalAttrs.pname;
              tag = finalAttrs.version;
              hash = "sha256-rjhLLeUj6US76/joRVBmYeqKsPVE5KzZGdE4eEilEKI";
            };

            nativeBuildInputs = with pkgs; [ autoreconfHook pkg-config ];
            buildInputs = with pkgs; [ openssl ];

            hardeningDisable = [ "format" ];

            configureFlags = [
              "--with-probe-type=generic"
              "--disable-systemd"
              "--disable-chown"
              "--disable-setcap-install"
              "--runstatedir=/run/ripe-atlas"
              "--sysconfdir=/var/lib/ripe-atlas/conf"
              "--localstatedir=/var/lib/ripe-atlas"
            ];

            installFlags = [
              "sysconfdir=${placeholder "out"}/etc"
              "localstatedir=${placeholder "out"}/var"
              "runstatedir=${placeholder "out"}/run"
            ];

            preBuild = ''
              sed -i '/install-exec-local:/,/^$/d' Makefile
            '';

             meta = {
               description = "Software probes for the RIPE ATLAS project.";
               homepage = "https://github.com/RIPE-NCC/ripe-atlas-software-probe";
               changelog = "https://github.com/RIPE-NCC/ripe-atlas-software-probe/blob/v${finalAttrs.version}/CHANGES.rst";
               license = pkgs.lib.licenses.gpl3Only;
               maintainers = with pkgs.lib.maintainers; [ l33tname ];
             };
          });
        });

      nixosModules.default = { config, lib, pkgs, ... }:
        let
          cfg = config.services.ripe-atlas-software-probe;
          defaultPackage = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
        in
        {
          options.services.ripe-atlas-software-probe = {
            enable = lib.mkEnableOption "RIPE Atlas Software Probe";
            
            package = lib.mkOption {
              type = lib.types.package;
              default = defaultPackage;
            };

            user = lib.mkOption {
              type = lib.types.str;
              default = "ripe-atlas";
            };
          };

          config = lib.mkIf cfg.enable {
            users.users."${cfg.user}" = {
              isSystemUser = true;
              group = cfg.user;
              description = "RIPE Atlas Probe User";
            };
            users.groups."${cfg.user}" = {};
            
            users.users."ripe-atlas-measurement" = {
              isSystemUser = true;
              group = cfg.user;
            };

            systemd.services.ripe-atlas = {
              description = "RIPE Atlas Software Probe";
              wantedBy = [ "multi-user.target" ];
              after = [ "network-online.target" ];
              wants = [ "network-online.target" ];

              path = with pkgs; [ 
                iproute2 
                net-tools   # Provides 'ifconfig'
                procps      # Provides 'pidof'
                openssh
                coreutils
                gnugrep 
                gawk 
              ];

              serviceConfig = {
                ExecStart = "${cfg.package}/bin/ripe-atlas";
                User = cfg.user;
                Group = cfg.user;
                
                RuntimeDirectory = "ripe-atlas";
                StateDirectory = "ripe-atlas";
                StateDirectoryMode = "0755";
                
                AmbientCapabilities = [ "CAP_NET_RAW" ];
                CapabilityBoundingSet = [ "CAP_NET_RAW" ];

                # --- FIX 2: Create cron subdirectories ---
                ExecStartPre = pkgs.writeShellScript "ripe-atlas-init" ''
                  mkdir -p /var/lib/ripe-atlas/conf/ripe-atlas
                  echo "prod" > /var/lib/ripe-atlas/conf/ripe-atlas/mode
                  mkdir -p /var/lib/ripe-atlas/spool/ripe-atlas/data/new
                  
                  # Create the cron directories 0-9
                  for i in {0..9}; do
                    mkdir -p /var/lib/ripe-atlas/spool/ripe-atlas/crons/$i
                  done
                  
                  mkdir -p /run/ripe-atlas/ripe-atlas/status
                  mkdir -p /run/ripe-atlas/ripe-atlas/pids
                  
                  chown -R ${cfg.user}:${cfg.user} /var/lib/ripe-atlas
                  chown -R ${cfg.user}:${cfg.user} /run/ripe-atlas
                '';
              };
            };
          };
        };
    };
}
```
Its still not enough to register but it's closer
```
Jan 11 10:13:35 systemd[1]: Starting RIPE Atlas Software Probe...
Jan 11 10:13:35 systemd[1]: Started RIPE Atlas Software Probe.
Jan 11 10:13:35 ripe-atlas[211214]: grep: warning: stray \ before /
Jan 11 10:13:35 ripe-atlas[211193]: RESULT 9000 done 1768126415 7aebd0f122a3 STARTING ATLAS system initialized (reboot count 0)
Jan 11 10:13:35 ripe-atlas[211193]: RESULT 9000 done 1768126415 7aebd0f122a3 STARTING TELNETD LOCALLY
Jan 11 10:13:35 ripe-atlas[211298]: lo: flags=73<UP,LOOPBACK,RUNNING>  mtu 65536
Jan 11 10:13:35 ripe-atlas[211298]:         inet 127.0.0.1  netmask 255.0.0.0
Jan 11 10:13:35 ripe-atlas[211298]:         inet6 ::1  prefixlen 128  scopeid 0x10<host>
Jan 11 10:13:35 ripe-atlas[211298]:         loop  txqueuelen 1000  (Local Loopback)
Jan 11 10:13:35 ripe-atlas[211298]:         RX packets 0  bytes 0 (0.0 B)
Jan 11 10:13:35 ripe-atlas[211298]:         RX errors 0  dropped 0  overruns 0  frame 0
Jan 11 10:13:35 ripe-atlas[211298]:         TX packets 0  bytes 0 (0.0 B)
Jan 11 10:13:35 ripe-atlas[211298]:         TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0
Jan 11 10:13:35 perd[211302]: crond (busybox 1.26.2) started, log level 8
Jan 11 10:13:35 eperd[211304]: crond (busybox 1.26.2) started, log level 8
Jan 11 10:13:35 eperd[211304]: root: No such file or directory
Jan 11 10:13:35 ripe-atlas[211193]: RESULT 9006 done 1768126415 7aebd0f122a3 no reginit.vol start registration
Jan 11 10:13:35 ripe-atlas[211193]: /run/ripe-atlas/ripe-atlas/status/reginit.vol does not exist try new reg
Jan 11 10:13:38 ripe-atlas[211193]: Ping failed
Jan 11 10:13:38 ripe-atlas[211193]: start reg
Jan 11 10:13:38 ripe-atlas[211315]: ATLAS registration starting
Jan 11 10:13:38 ripe-atlas[211315]: REASON_FOR_REGISTRATION NEW NO previous state files
Jan 11 10:13:38 ripe-atlas[211315]: REGHOSTS reg03.atlas.ripe.net 193.0.19.246 2001:67c:2e8:11::c100:13f6 reg04.atlas.ripe.net 193.0.19.247 2001:67c:2e8:11::c100:13f7
Jan 11 10:13:38 ripe-atlas[211315]: ssh -p 443 atlas@reg03.atlas.ripe.net INIT
Jan 11 10:13:38 ripe-atlas[211315]: 127  REGINIT exit with error
Jan 11 10:13:38 ripe-atlas[211337]: condmv: not moving, destination '/var/lib/ripe-atlas/spool/ripe-atlas/data/out/simpleping' exists
```
I think something with the busybox binarys does not work properly yet.
