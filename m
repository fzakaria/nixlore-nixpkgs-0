From: "ZeHuaJun" <zehuajun@zehuajun.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nidaqmx: add missing runtime dependencies
Date: Tue, 01 Sep 2026 13:03:46 +0000
Message-ID: <558789.patch.1702053a6cee@nixpkgs.nixlore.dev>
In-Reply-To: <558789@nixpkgs.nixlore.dev>
References: <558789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558789/commits/1702053a6cee0e2b7ae35e5622f9d20dc127540c
X-GitHub-Login: zehuajun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nidaqmx/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/nidaqmx/default.nix b/pkgs/development/python-modules/nidaqmx/default.nix
index 60de3d7e2a85..e7afd3137b7d 100644
--- a/pkgs/development/python-modules/nidaqmx/default.nix
+++ b/pkgs/development/python-modules/nidaqmx/default.nix
@@ -8,6 +8,7 @@
   fetchFromGitHub,
   grpcio,
   hightime,
+  nitypes,
   numpy,
   poetry-core,
   protobuf,
@@ -16,6 +17,7 @@
   sphinx-rtd-theme,
   sphinx,
   toml,
+  typing-extensions,
   tzlocal,
 }:
 
@@ -37,9 +39,11 @@ buildPythonPackage rec {
     click
     deprecation
     hightime
+    nitypes
     numpy
     python-decouple
     requests
+    typing-extensions
     tzlocal
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
