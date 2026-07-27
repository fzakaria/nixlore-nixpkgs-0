From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Navidrome: Unable to access library directories outside CWD
Date: Mon, 27 Jul 2026 02:40:14 +0000
Message-ID: <546083.c5086741184@nixpkgs.nixlore.dev>
In-Reply-To: <546083@nixpkgs.nixlore.dev>
References: <546083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546083#issuecomment-5086741184
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not working <https://github.com/RossSmyth/nixos/blob/0d0e18184dfe4c7f72f115d266d8caeb41722240/nixos/navidrome.nix>
```ini
[Unit]
After=network.target
Description=Navidrome Media Server

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/m8nn5ci788h2xbswl4dnz1rzgahfmsw2-glibc-locales-2.42-67/lib/locale/locale-archive"
Environment="PATH=/nix/store/mp8s10fwm685azvvv1qq7zyf7iajjlj8-coreutils-9.11/bin:/nix/store/m1p6gxgxis75rn0d549ny2y8gpxjv9pd-findutils-4.10.0/bin:/nix/store/xj9dgyqrcq8hrf4mrkvbcp4pa3hgrbhy-gnugrep-3.12/bin:/nix/store/x2kfd3hnhqk8d6kxkyffpk7lyaz8iy76-gnused-4.10/bin:/nix/store/axx9bvf0dmah41f39ds9xdkds1lsz6z9-systemd-261/bin:/nix/store/mp8s10fwm685azvvv1qq7zyf7iajjlj8-coreutils-9.11/sbin:/nix/store/m1p6gxgxis75rn0d549ny2y8gpxjv9pd-findutils-4.10.0/sbin:/nix/store/xj9dgyqrcq8hrf4mrkvbcp4pa3hgrbhy-gnugrep-3.12/sbin:/nix/store/x2kfd3hnhqk8d6kxkyffpk7lyaz8iy76-gnused-4.10/sbin:/nix/store/axx9bvf0dmah41f39ds9xdkds1lsz6z9-systemd-261/sbin"
Environment="TZDIR=/nix/store/q30qxdihnn8xrihbdzy1r8iz1zvjkqzn-tzdata-2026b/share/zoneinfo"
BindReadOnlyPaths=/nix/store/jbaa74glf4rpazfgnn1596557mdrrnq2-nss-cacert-3.125/etc/ssl/certs/ca-bundle.crt:/etc/ssl/certs/ca-certificates.crt
BindReadOnlyPaths=/nix/store
BindReadOnlyPaths=/etc
BindReadOnlyPaths=/media/lib/music
CapabilityBoundingSet=
EnvironmentFile=/run/agenix/navidrome
ExecStart=/nix/store/wkf0la083izkr3npii59wvrgmb9dvszb-navidrome-0.63.2/bin/navidrome --configfile /nix/store/m2wam07vpx8hxrjkfwj5qb65w4264046-navidrome.json

Group=navidrome
LockPersonality=true
MemoryDenyWriteExecute=false
PrivateDevices=true
PrivateUsers=true
ProtectClock=true
ProtectControlGroups=true
ProtectHome=true
ProtectHostname=true
ProtectKernelLogs=true
ProtectKernelModules=true
ProtectKernelTunables=true
ReadWritePaths=
RestrictAddressFamilies=AF_UNIX
RestrictAddressFamilies=AF_INET
RestrictAddressFamilies=AF_INET6
RestrictNamespaces=true
RestrictRealtime=true
RootDirectory=/run/navidrome
RuntimeDirectory=navidrome
StateDirectory=navidrome
SystemCallArchitectures=native
SystemCallFilter=@system-service
SystemCallFilter=~@privileged
UMask=0066
User=navidrome
WorkingDirectory=/var/lib/navidrome

[Install]
WantedBy=multi-user.target
```
Working <https://github.com/RossSmyth/nixos/blob/a05e69a734fdcf32da066612c6a3f3b539bc0ea1/nixos/navidrome.nix>
```ini
# /etc/systemd/system/navidrome.service -> /nix/store/0s5yy7s8z6fwnh88kw8brg7hihbcr9jc-unit-navidrome.service/navidrome.service
[Unit]
After=network.target
Description=Navidrome Media Server

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/m8nn5ci788h2xbswl4dnz1rzgahfmsw2-glibc-locales-2.42-67/lib/locale/locale-archive"
Environment="PATH=/nix/store/mp8s10fwm685azvvv1qq7zyf7iajjlj8-coreutils-9.11/bin:/nix/store/m1p6gxgxis75rn0d549ny2y8gpxjv9pd-findutils-4.10.0/bin:/nix/store/xj9dgyqrcq8hrf4mrkvbcp4pa3hgrbhy-gnugrep-3.12/bin:/nix/store/x2kfd3hnhqk8d6kxkyffpk7lyaz8iy76-gnused-4.10/bin:/nix/store/axx9bvf0dmah41f39ds9xdkds1lsz6z9-systemd-261/bin:/nix/store/mp8s10fwm685azvvv1qq7zyf7iajjlj8-coreutils-9.11/sbin:/nix/store/m1p6gxgxis75rn0d549ny2y8gpxjv9pd-findutils-4.10.0/sbin:/nix/store/xj9dgyqrcq8hrf4mrkvbcp4pa3hgrbhy-gnugrep-3.12/sbin:/nix/store/x2kfd3hnhqk8d6kxkyffpk7lyaz8iy76-gnused-4.10/sbin:/nix/store/axx9bvf0dmah41f39ds9xdkds1lsz6z9-systemd-261/sbin"
Environment="TZDIR=/nix/store/q30qxdihnn8xrihbdzy1r8iz1zvjkqzn-tzdata-2026b/share/zoneinfo"
BindPaths=/var/lib/navidrome
BindPaths=/var/lib/navidrome/cache
BindReadOnlyPaths=/nix/store/jbaa74glf4rpazfgnn1596557mdrrnq2-nss-cacert-3.125/etc/ssl/certs/ca-bundle.crt:/etc/ssl/certs/ca-certificates.crt
BindReadOnlyPaths=/nix/store
BindReadOnlyPaths=/etc
BindReadOnlyPaths=/media/lib/music
CapabilityBoundingSet=
EnvironmentFile=/run/agenix/navidrome
ExecStart=/nix/store/wkf0la083izkr3npii59wvrgmb9dvszb-navidrome-0.63.2/bin/navidrome --configfile /nix/store/x4v7bcajzq82i1bgz6249d2vc5mwaawv-navidrome.json

Group=navidrome
LockPersonality=true
MemoryDenyWriteExecute=false
PrivateDevices=true
PrivateUsers=true
ProtectClock=true
ProtectControlGroups=true
ProtectHome=true
ProtectHostname=true
ProtectKernelLogs=true
ProtectKernelModules=true
ProtectKernelTunables=true
ReadWritePaths=
RestrictAddressFamilies=AF_UNIX
RestrictAddressFamilies=AF_INET
RestrictAddressFamilies=AF_INET6
RestrictNamespaces=true
RestrictRealtime=true
RootDirectory=/run/navidrome
RuntimeDirectory=navidrome
StateDirectory=navidrome
SystemCallArchitectures=native
SystemCallFilter=@system-service
SystemCallFilter=~@privileged
UMask=0066
User=navidrome
WorkingDirectory=/

[Install]
WantedBy=multi-user.target
```
Diff
```diff
--- /nix/store/jzx9f0j2ya3qjlz8h2nm4s5ja6zhghf7-system-units/navidrome.service	1969-12-31 19:00:01.000000000 -0500
+++ -	2026-07-26 22:33:32.833973341 -0400
@@ -1,3 +1,4 @@
+# /etc/systemd/system/navidrome.service -> /nix/store/0s5yy7s8z6fwnh88kw8brg7hihbcr9jc-unit-navidrome.service/navidrome.service
 [Unit]
 After=network.target
 Description=Navidrome Media Server
@@ -6,13 +7,15 @@
 Environment="LOCALE_ARCHIVE=/nix/store/m8nn5ci788h2xbswl4dnz1rzgahfmsw2-glibc-locales-2.42-67/lib/locale/locale-archive"
 Environment="PATH=/nix/store/mp8s10fwm685azvvv1qq7zyf7iajjlj8-coreutils-9.11/bin:/nix/store/m1p6gxgxis75rn0d549ny2y8gpxjv9pd-findutils-4.10.0/bin:/nix/store/xj9dgyqrcq8hrf4mrkvbcp4pa3hgrbhy-gnugrep-3.12/bin:/nix/store/x2kfd3hnhqk8d6kxkyffpk7lyaz8iy76-gnused-4.10/bin:/nix/store/axx9bvf0dmah41f39ds9xdkds1lsz6z9-systemd-261/bin:/nix/store/mp8s10fwm685azvvv1qq7zyf7iajjlj8-coreutils-9.11/sbin:/nix/store/m1p6gxgxis75rn0d549ny2y8gpxjv9pd-findutils-4.10.0/sbin:/nix/store/xj9dgyqrcq8hrf4mrkvbcp4pa3hgrbhy-gnugrep-3.12/sbin:/nix/store/x2kfd3hnhqk8d6kxkyffpk7lyaz8iy76-gnused-4.10/sbin:/nix/store/axx9bvf0dmah41f39ds9xdkds1lsz6z9-systemd-261/sbin"
 Environment="TZDIR=/nix/store/q30qxdihnn8xrihbdzy1r8iz1zvjkqzn-tzdata-2026b/share/zoneinfo"
+BindPaths=/var/lib/navidrome
+BindPaths=/var/lib/navidrome/cache
 BindReadOnlyPaths=/nix/store/jbaa74glf4rpazfgnn1596557mdrrnq2-nss-cacert-3.125/etc/ssl/certs/ca-bundle.crt:/etc/ssl/certs/ca-certificates.crt
 BindReadOnlyPaths=/nix/store
 BindReadOnlyPaths=/etc
 BindReadOnlyPaths=/media/lib/music
 CapabilityBoundingSet=
 EnvironmentFile=/run/agenix/navidrome
-ExecStart=/nix/store/wkf0la083izkr3npii59wvrgmb9dvszb-navidrome-0.63.2/bin/navidrome --configfile /nix/store/m2wam07vpx8hxrjkfwj5qb65w4264046-navidrome.json
+ExecStart=/nix/store/wkf0la083izkr3npii59wvrgmb9dvszb-navidrome-0.63.2/bin/navidrome --configfile /nix/store/x4v7bcajzq82i1bgz6249d2vc5mwaawv-navidrome.json
 
 Group=navidrome
 LockPersonality=true
@@ -40,7 +43,7 @@
 SystemCallFilter=~@privileged
 UMask=0066
 User=navidrome
-WorkingDirectory=/var/lib/navidrome
+WorkingDirectory=/
 
 [Install]
 WantedBy=multi-user.target
```
The `BindPaths` are not required, as in it will run and the library scan will be successful, but if they are not used then the database is created at `/` in the pivot_root and whenever the service stops the database is destroyed (since it is in `/run/navidrome` and thus a tmpfs)
