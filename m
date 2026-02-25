From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.edalize: only add cocotb dependency if supported
Date: Wed, 25 Feb 2026 17:20:26 +0000
Message-ID: <494093.patch.e92f6a5da6d9@nixpkgs.nixlore.dev>
In-Reply-To: <494093@nixpkgs.nixlore.dev>
References: <494093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494093/commits/e92f6a5da6d99f8b70201db420b290a94133b50e
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/edalize/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/edalize/default.nix b/pkgs/development/python-modules/edalize/default.nix
index 4473c35d79d0..053c39c41893 100644
--- a/pkgs/development/python-modules/edalize/default.nix
+++ b/pkgs/development/python-modules/edalize/default.nix
@@ -13,7 +13,15 @@
   which,
   yosys,
 }:
-
+let
+  # cocotb should build if it is at at least v2.1 or python is v3.13 or lower
+  # https://github.com/cocotb/cocotb/issues/4708#issuecomment-2923059120
+  cocotbPyVer =
+    (lib.head (lib.filter (x: x.pname == "python3") cocotb.propagatedBuildInputs)).version;
+  cocotbCanBuild =
+    ((lib.compareVersions cocotb.version "2.1.0") != -1)
+    || ((lib.compareVersions cocotbPyVer "3.14.0") == -1);
+in
 buildPythonPackage rec {
   pname = "edalize";
   version = "0.6.4";
@@ -39,7 +47,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ jinja2 ];
 
-  dependencies = [ cocotb ];
+  dependencies = lib.optional cocotbCanBuild cocotb;
 
   optional-dependencies = {
     reporting = [
