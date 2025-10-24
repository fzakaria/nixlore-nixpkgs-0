From: "Jan Christoph Bischko" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mackup: 0.8.41 -> 0.9.3
Date: Fri, 24 Oct 2025 11:06:12 +0000
Message-ID: <455198.patch.74ae5481522f@nixpkgs.nixlore.dev>
In-Reply-To: <455198@nixpkgs.nixlore.dev>
References: <455198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455198/commits/74ae5481522f7e9b23536fbdf41ad5475daa0ba6
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mackup/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/mackup/package.nix b/pkgs/by-name/ma/mackup/package.nix
index 63113960f5ec..f3594b8a3b72 100644
--- a/pkgs/by-name/ma/mackup/package.nix
+++ b/pkgs/by-name/ma/mackup/package.nix
@@ -1,19 +1,20 @@
 {
-  lib,
-  python3Packages,
   fetchFromGitHub,
+  lib,
   procps,
+  python3Packages,
+  stdenv,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "mackup";
-  version = "0.8.41";
+  version = "0.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lra";
     repo = "mackup";
     rev = "${version}";
-    hash = "sha256-eWSBl8BTg2FLI21DQcnepBFPF08bfm0V8lYB4mMbAiw=";
+    hash = "sha256-ysVABY/PWwqbWEATpzIrMkppHExOxDcia5HFr+VGQQc=";
   };
 
   postPatch = ''
@@ -21,9 +22,9 @@ python3Packages.buildPythonApplication rec {
       --replace-fail '"/usr/bin/pgrep"' '"${lib.getExe' procps "pgrep"}"' \
   '';
 
-  build-system = with python3Packages; [ poetry-core ];
+  build-system = with python3Packages; [ hatchling ];
 
-  dependencies = with python3Packages; [ docopt ];
+  dependencies = with python3Packages; [ docopt-ng ];
 
   pythonImportsCheck = [ "mackup" ];
 
@@ -32,7 +33,7 @@ python3Packages.buildPythonApplication rec {
   pytestFlagsArray = [ "tests/*.py" ];
 
   # Disabling tests failing on darwin due to a missing pgrep binary on procps
-  disabledTests = [ "test_is_process_running" ];
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [ "test_is_process_running" ];
 
   meta = {
     description = "A tool to keep your application settings in sync (OS X/Linux)";
