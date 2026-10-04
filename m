From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Sun, 04 Oct 2026 10:24:10 +0000
Message-ID: <548689.c5978998170@nixpkgs.nixlore.dev>
In-Reply-To: <548689@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#issuecomment-5978998170
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nicer to review if you were to split it into multiple smaller independent commit. For example, the `appConfig` end `demoAgent` options are orthogonal to the `settings` change. As it is now, the diff is completely unreadable.

Also, comparing the outputs of `nix-build -E  '(import ./nixos { configuration = { services.geoclue2.enable = true; }; }).config.system.build.etc'`, I see there is some difference unaccounted for:


```diff
--- /nix/store/fgx6ng3v9q6s6h72w2q1ihk797hm7rzv-etc/etc/geoclue/geoclue.conf
+++ /nix/store/j0g14hkfi04firck6bp0ibwlpzwq820q-etc/etc/geoclue/geoclue.conf
@@ -5,6 +5,9 @@
 whitelist=gnome-shell;io.elementary.desktop.agent-geoclue2;geoclue-demo-agent
 
 [cdma]
+enable=true
+
+[compass]
 enable=true
 
 [epiphany]
@@ -17,11 +20,35 @@
 system=false
 users=
 
+[gnome-color-panel]
+allowed=true
+system=true
+users=
+
+[gnome-datetime-panel]
+allowed=true
+system=true
+users=
+
+[io.elementary.desktop.agent-geoclue2]
+allowed=true
+system=true
+users=
+
+[ip]
+enable=true
+method=ichnaea
+
 [modem-gps]
 enable=true
 
 [network-nmea]
 enable=true
+
+[org.gnome.Shell]
+allowed=true
+system=true
+users=
 
 [static-source]
 enable=false
@@ -29,6 +56,4 @@
 [wifi]
 enable=true
 submission-nick=geoclue
-submission-url=https://api.beacondb.net/v2/geosubmit
 submit-data=false
-url=https://api.beacondb.net/v1/geolocate
```
