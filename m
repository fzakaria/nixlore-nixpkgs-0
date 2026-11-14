From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mitmproxy: use unversioned aioquic
Date: Sat, 14 Nov 2026 21:52:12 +0000
Message-ID: <588368.patch.6236434262f5@nixpkgs.nixlore.dev>
In-Reply-To: <588368@nixpkgs.nixlore.dev>
References: <588368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588368/commits/6236434262f5d164107ea9f5d6969679218da283
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mitmproxy/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index b8acdbcb99a2..8ac88f3fd2ec 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  aioquic_1_2,
+  aioquic,
   argon2-cffi,
   asgiref,
   backports-zstd,
@@ -72,7 +72,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    aioquic_1_2
+    aioquic
     argon2-cffi
     asgiref
     brotli
@@ -170,6 +170,7 @@ buildPythonPackage rec {
   };
 
   meta = {
+    broken = lib.versionAtLeast aioquic.version "1.3";
     description = "Man-in-the-middle proxy";
     homepage = "https://mitmproxy.org/";
     changelog = "https://github.com/mitmproxy/mitmproxy/blob/${src.tag}/CHANGELOG.md";
