From: "Frank Doepper" <woffs@woffs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagiosPlugins.check_ssl_cert: fix `-f` and missing tools
Date: Mon, 29 Sep 2025 12:55:10 +0000
Message-ID: <447169.patch.7542a465283e@nixpkgs.nixlore.dev>
In-Reply-To: <447169@nixpkgs.nixlore.dev>
References: <447169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447169/commits/7542a465283e832dcc69983f968899a3d531a7f8
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replace /bin/cat with cat from coreutils (in PATH anyway)
- add missing gnugrep gnused nettools gawk
---
 .../nagios-plugins/check_ssl_cert/default.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
index 6642bf7a5eb3..86e82dc5f223 100644
--- a/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
@@ -14,6 +14,10 @@
   python3,
   stdenv,
   which,
+  gnugrep,
+  gnused,
+  net-tools,
+  gawk,
 }:
 
 stdenv.mkDerivation rec {
@@ -34,14 +38,21 @@ stdenv.mkDerivation rec {
     "MANDIR=$(out)/share/man"
   ];
 
+  postPatch = ''
+    substituteInPlace check_ssl_cert --replace-fail \
+      /bin/cat \
+      cat
+  '';
+
   postInstall = ''
     wrapProgram $out/bin/check_ssl_cert \
       --prefix PATH : "${
         lib.makeBinPath (
           [
             bc
-            bind # host and dig binary
-            coreutils # date and timeout binary
+            bind.host
+            bind.dnsutils # dig
+            coreutils # date, timeout, cat
             curl
             file
             netcat-gnu
@@ -49,6 +60,10 @@ stdenv.mkDerivation rec {
             openssl
             python3
             which
+            gnugrep
+            gnused
+            net-tools # hostname
+            gawk
           ]
           ++ lib.optional stdenv.hostPlatform.isLinux iproute2
         )
