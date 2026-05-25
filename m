From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos/nixops-dns, nixops-dns: drop
Date: Mon, 25 May 2026 08:25:03 +0000
Message-ID: <523922.patch.2548b95848b0@nixpkgs.nixlore.dev>
In-Reply-To: <523922@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922/commits/2548b95848b00cf966df2675b44681830d7d359d
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

old repo: https://github.com/museoa/nixops-dns
---
 nixos/modules/module-list.nix                 |  1 -
 nixos/modules/rename.nix                      |  3 +
 .../services/networking/nixops-dns.nix        | 83 -------------------
 pkgs/by-name/ni/nixops-dns/package.nix        | 35 --------
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 4 insertions(+), 119 deletions(-)
 delete mode 100644 nixos/modules/services/networking/nixops-dns.nix
 delete mode 100644 pkgs/by-name/ni/nixops-dns/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 00b07bed4e56..6a27b9978750 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1382,7 +1382,6 @@
   ./services/networking/ngircd.nix
   ./services/networking/nix-serve.nix
   ./services/networking/nix-store-gcs-proxy.nix
-  ./services/networking/nixops-dns.nix
   ./services/networking/nm-file-secret-agent.nix
   ./services/networking/nmtrust.nix
   ./services/networking/nncp.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 76c73db06d99..84868ce46ce1 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -605,6 +605,9 @@ in
       services.castopod has been removed together with pkgs.castopod.
     '')
     (mkRemovedOptionModule [ "services" "scx" ] "Please migrate to services.scx-loader instead.")
+    (mkRemovedOptionModule [ "services" "nixops-dns" ] ''
+      services.nixops-dns has been removed together with pkgs.nixops-dns.
+    '')
     # Do NOT add any option renames here, see top of the file
   ];
 }
diff --git a/nixos/modules/services/networking/nixops-dns.nix b/nixos/modules/services/networking/nixops-dns.nix
deleted file mode 100644
index 55434c4fa53f..000000000000
--- a/nixos/modules/services/networking/nixops-dns.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-with lib;
-let
-  pkg = pkgs.nixops-dns;
-  cfg = config.services.nixops-dns;
-in
-
-{
-  options = {
-    services.nixops-dns = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable the nixops-dns resolution
-          of NixOps virtual machines via dnsmasq and fake domain name.
-        '';
-      };
-
-      user = mkOption {
-        type = types.str;
-        description = ''
-          The user the nixops-dns daemon should run as.
-          This should be the user, which is also used for nixops and
-          have the .nixops directory in its home.
-        '';
-      };
-
-      domain = mkOption {
-        type = types.str;
-        description = ''
-          Fake domain name to resolve to NixOps virtual machines.
-
-          For example "ops" will resolve "vm.ops".
-        '';
-        default = "ops";
-      };
-
-      dnsmasq = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Enable dnsmasq forwarding to nixops-dns. This allows to use
-          nixops-dns for `services.nixops-dns.domain` resolution
-          while forwarding the rest of the queries to original resolvers.
-        '';
-      };
-
-    };
-  };
-
-  config = mkIf cfg.enable {
-    systemd.services.nixops-dns = {
-      description = "nixops-dns: DNS server for resolving NixOps machines";
-      wantedBy = [ "multi-user.target" ];
-
-      serviceConfig = {
-        Type = "simple";
-        User = cfg.user;
-        ExecStart = "${pkg}/bin/nixops-dns --domain=.${cfg.domain}";
-      };
-    };
-
-    services.dnsmasq = mkIf cfg.dnsmasq {
-      enable = true;
-      resolveLocalQueries = true;
-      servers = [
-        "/${cfg.domain}/127.0.0.1#5300"
-      ];
-      settings = {
-        bind-interfaces = true;
-        listen-address = "127.0.0.1";
-      };
-    };
-
-  };
-}
diff --git a/pkgs/by-name/ni/nixops-dns/package.nix b/pkgs/by-name/ni/nixops-dns/package.nix
deleted file mode 100644
index 1e2f1d9bf0fe..000000000000
--- a/pkgs/by-name/ni/nixops-dns/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "nixops-dns";
-  version = "1.0.1";
-
-  src = fetchFromGitHub {
-    owner = "museoa";
-    repo = "nixops-dns";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-d3vVm6YeQTOAE5HFSKI01L9ZqfbQKrdoLsMwHP5HulE=";
-  };
-
-  vendorHash = "sha256-3DVNjvW0AAdogpTi3GMnn92FqqOUWNdQvRBityyKwcI=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    homepage = "https://github.com/museoa/nixops-dns";
-    description = "DNS server for resolving NixOps machines";
-    mainProgram = "nixops-dns";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      kamilchm
-      sorki
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ad6facf142eb..9d59c2e46f00 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1979,6 +1979,7 @@ mapAliases {
   nixfmt-rfc-style = warnAlias "nixfmt-rfc-style is now the same as pkgs.nixfmt which should be used instead." nixfmt; # Added 2025-07-14
   nixForLinking = throw "nixForLinking has been removed, use `nixVersions.nixComponents_<version>` instead"; # Added 2025-08-14
   nixnote2 = throw "'nixnote2' has been removed as upstream has been unmaintained since 2017"; # Added 2026-04-26
+  nixops-dns = throw "'nixops-dns' is unmaintained and has been removed"; # Added 2026-05-25
   nixos-rebuild = nixos-rebuild-ng; # Added 2025-12-02
   nixosTest = throw "'nixosTest' has been renamed to/replaced by 'testers.nixosTest'"; # Converted to throw 2025-10-27
   nixStable = throw "'nixStable' has been renamed to/replaced by 'nixVersions.stable'"; # Converted to throw 2025-10-27
