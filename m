From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] busybox: refactor test fixes for consistency
Date: Tue, 23 Jun 2026 16:54:59 +0000
Message-ID: <534656.patch.cc8706d30155@nixpkgs.nixlore.dev>
In-Reply-To: <534656@nixpkgs.nixlore.dev>
References: <534656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534656/commits/cc8706d3015502dfc622a1e00fd1df5933e76c0c
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/busybox/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index 05f82e2e4779..14f1296c6dda 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -225,13 +225,6 @@ stdenv.mkDerivation (finalAttrs: {
       ];
 
       preCheck = ''
-        # Replace hard-coded dependencies on /bin
-        sed -i 's|/bin/date|${lib.getExe' coreutils "date"}|' testsuite/date/date-works-1
-
-        # wget tests rely on network access, use simple-http-server instead
-        simple-http-server --index &
-        sed -i 's|http://www.google.com|http://127.0.0.1:8000|' testsuite/wget/*
-
         skip-files() {
           for file in "$@"; do
             echo "echo SKIPPED $file; exit 0" > $file
@@ -252,6 +245,13 @@ stdenv.mkDerivation (finalAttrs: {
 
         pushd testsuite
 
+        # Replace hard-coded dependencies on /bin
+        sed -i 's|/bin/date|${lib.getExe' coreutils "date"}|' date/date-works-1
+
+        # wget tests rely on network access, use simple-http-server instead
+        simple-http-server --index &
+        sed -i 's|http://www.google.com|http://127.0.0.1:8000|' wget/*
+
         # /usr/bin doesn't exist in the sandbox, so use /nix/store instead
         sed -i "s|/usr/bin|/nix/store|" cpio.tests
         sed -i "s/usr/nix/g" cpio.tests
