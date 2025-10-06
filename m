From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.prefect: init at 3.4.22
Date: Mon, 06 Oct 2025 07:27:20 +0000
Message-ID: <449048.patch.55dc9cfe7e78@nixpkgs.nixlore.dev>
In-Reply-To: <449048@nixpkgs.nixlore.dev>
References: <449048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449048/commits/55dc9cfe7e78b6b147903ba66d0dd33ad086e306
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prefect: use toPythonModule for client library access
---
 pkgs/by-name/pr/prefect/package.nix | 1 +
 pkgs/top-level/python-packages.nix  | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/prefect/package.nix b/pkgs/by-name/pr/prefect/package.nix
index 2b56f9875b0a..93016880f11f 100644
--- a/pkgs/by-name/pr/prefect/package.nix
+++ b/pkgs/by-name/pr/prefect/package.nix
@@ -22,6 +22,7 @@ python3Packages.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "websockets"
+    "typer"
   ];
 
   build-system = with python3Packages; [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb31006dc940..6afe23857268 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12144,6 +12144,8 @@ self: super: with self; {
 
   precisely = callPackage ../development/python-modules/precisely { };
 
+  prefect = toPythonModule pkgs.prefect;
+
   prefixed = callPackage ../development/python-modules/prefixed { };
 
   preggy = callPackage ../development/python-modules/preggy { };
