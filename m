From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripe-atlas-software-probe: init at 5120
Date: Sat, 10 Jan 2026 15:58:48 +0000
Message-ID: <462627.c3733079704@nixpkgs.nixlore.dev>
In-Reply-To: <462627@nixpkgs.nixlore.dev>
References: <462627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462627#issuecomment-3733079704
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{
  lib,
  stdenv,
  fetchFromGitHub,
  autoreconfHook,
  openssl,
  pkg-config,
  withUser ? "ripe-atlas",
  withGroup ? "ripe-atlas",
  withMeasurementUser ? "ripe-atlas-measurement",
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "ripe-atlas-software-probe";
  version = "5120";

  src = fetchFromGitHub {
    owner = "ripe-ncc";
    repo = finalAttrs.pname;
    tag = finalAttrs.version;
    hash = "sha256-rjhLLeUj6US76/joRVBmYeqKsPVE5KzZGdE4eEilEKI";
  };

  nativeBuildInputs = [
    autoreconfHook
    pkg-config
  ];

  buildInputs = [ openssl ];

  hardeningDisable = [ "format" ];

  configureFlags = [
    "--with-probe-type=generic"
    "--disable-systemd"
    "--disable-chown"
    "--disable-setcap-install"
    "--runstatedir=/run"
    "--sysconfdir=${placeholder "out"}/var/lib/atlas"
    "--with-user=${withUser}"
    "--with-group=${withGroup}"
    "--with-measurement-user=${withMeasurementUser}"
  ];

  preBuild = ''
    sed -i '/install-exec-local:/,/^$/d' Makefile
  '';

  meta = {
    description = "Software probes for the RIPE ATLAS project.";
    homepage = "https://github.com/RIPE-NCC/ripe-atlas-software-probe";
    changelog = "https://github.com/RIPE-NCC/ripe-atlas-software-probe/blob/v${finalAttrs.version}/CHANGES.rst";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ l33tname ];
  };
})
```
I also started and came to a similar point. Problems with this is that on start up it tries to access paths not available / writable in nix. Things like `/etc/ripe-atlas/probe_key` seem hardcoded. And I don't know how to fix that best.

See ->
```
/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/bin/ripe-atlas      
grep: warning: stray \ before /
Generating public/private rsa key pair.
Saving key "/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/etc/ripe-atlas/probe_key" failed: Permission denied
chown: invalid user: ‘ripe-atlas:ripe-atlas’
/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/libexec/ripe-atlas/scripts/linux-functions.sh: line 181: /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/etc/ripe-atlas/probe_key.pub: No such file or directory
cp: cannot create regular file '/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/etc/ripe-atlas/reg_servers.sh': Permission denied
mkdir: cannot create directory ‘/run/ripe-atlas’: Permission denied
mkdir: cannot create directory ‘/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var’: Permission denied
mkdir: cannot create directory ‘/run/ripe-atlas’: Permission denied
mkdir: cannot create directory ‘/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var’: Permission denied
mkdir: cannot create directory ‘/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var’: Permission denied
mkdir: cannot create directory ‘/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var’: Permission denied
mkdir: cannot create directory ‘/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var’: Permission denied
mkdir: cannot create directory ‘/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var’: Permission denied
/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/bin/ripe-atlas: line 48: /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var/spool/ripe-atlas/data/new/simpleping: No such file or directory
mkdir: cannot create directory ‘/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var’: Permission denied
mkdir: cannot create directory ‘/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var’: Permission denied
/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/bin/ripe-atlas: line 73: /run/ripe-atlas/status/p_to_c_report_header: No such file or directory
cp: cannot create regular file '/run/ripe-atlas/status/known_hosts': No such file or directory
/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/bin/ripe-atlas: line 107: /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var/spool/ripe-atlas/data/new/reboot-count.txt: No such file or directory
cat: /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var/spool/ripe-atlas/data/new/reboot-count.txt: No such file or directory
/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/bin/ripe-atlas: line 112: /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var/spool/ripe-atlas/data/new/simpleping: No such file or directory
RESULT 9000 done 1768059821 2a7cc1b75f51 STARTING ATLAS system initialized (reboot count )
RESULT 9000 done 1768059821 2a7cc1b75f51 STARTING TELNETD LOCALLY
/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/bin/ripe-atlas: line 116: /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var/spool/ripe-atlas/data/new/simpleping: No such file or directory

lo: flags=73<UP,LOOPBACK,RUNNING>  mtu 65536
        inet 127.0.0.1  netmask 255.0.0.0
        inet6 ::1  prefixlen 128  scopeid 0x10<host>
        loop  txqueuelen 1000  (Local Loopback)
        RX packets 194524  bytes 36304899 (34.6 MiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 194524  bytes 36304899 (34.6 MiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

telnetd: parse error in /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/share/ripe-atlas/measurement.conf, line 2: unknown user/group
perd: parse error in /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/share/ripe-atlas/measurement.conf, line 2: unknown user/group
eperd: parse error in /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/share/ripe-atlas/measurement.conf, line 2: unknown user/group
RESULT 9006 done 1768059821 2a7cc1b75f51 no reginit.vol start registration
/run/ripe-atlas/status/reginit.vol does not exist try new reg
eooqd: parse error in /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/share/ripe-atlas/measurement.conf, line 2: unknown user/group
ooqd: error writing PID file '/run/ripe-atlas/pids/eooqd.pid.vol'; No such file or directory
onlyuptime: parse error in /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/share/ripe-atlas/measurement.conf, line 2: unknown user/group
evping: parse error in /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/share/ripe-atlas/measurement.conf, line 2: unknown user/group
evping: ping: unable to append to '/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var/spool/ripe-atlas/data/new/simpleping'
evping_ops.init failed
Ping failed
start reg
ATLAS registration starting
touch: cannot touch '/run/ripe-atlas/status/reginit.vol': No such file or directory
/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/libexec/ripe-atlas/scripts/reginit.sh: line 47: cd: /run/ripe-atlas/status: No such file or directory
/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/libexec/ripe-atlas/scripts/reginit.sh: line 49: /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/etc/ripe-atlas/reg_servers.sh: No such file or directory
rptaddrs: parse error in /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/share/ripe-atlas/measurement.conf, line 2: unknown user/group
rptaddrs: cache name '/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var/spool/ripe-atlas/data/new/v6addr.vol' too long
/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/bin/ripe-atlas: line 263: /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/var/spool/ripe-atlas/data/new/simpleping: No such file or directory
condmv: parse error in /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/share/ripe-atlas/measurement.conf, line 2: unknown user/group
condmv: parse error in /nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/share/ripe-atlas/measurement.conf, line 2: unknown user/group
/nix/store/6n5niq9dkxg793qj1gylbyr6nyds8mgq-ripe-atlas-software-probe-5120/bin/ripe-atlas: line 267: /run/ripe-atlas/status/currenttime.txt: No such file or directory
```
