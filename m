From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytcc: 2.7.2 -> 2.8.0
Date: Wed, 27 Aug 2025 23:22:41 +0000
Message-ID: <437712.patch.4bd7810cc62e@nixpkgs.nixlore.dev>
In-Reply-To: <437712@nixpkgs.nixlore.dev>
References: <437712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437712/commits/4bd7810cc62e34e387662a38bf0e18945454cabe
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytcc/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yt/ytcc/package.nix b/pkgs/by-name/yt/ytcc/package.nix
index 9831cd461c77..34adb6af4991 100644
--- a/pkgs/by-name/yt/ytcc/package.nix
+++ b/pkgs/by-name/yt/ytcc/package.nix
@@ -7,16 +7,19 @@
   versionCheckHook,
 }:
 
-python3Packages.buildPythonApplication rec {
+let
+  version = "2.8.0";
+in
+python3Packages.buildPythonApplication {
   pname = "ytcc";
-  version = "2.7.2";
+  inherit version;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "woefe";
     repo = "ytcc";
     tag = "v${version}";
-    hash = "sha256-PNSkIp6CJvgirO3k2lB0nOVEC1+znhn3/OyRIJ1EANI=";
+    hash = "sha256-6Z5xoGbOtJnPlPj5GS9ElRkuuNd+ON9RsZyl5VLzLE0=";
   };
 
   build-system = with python3Packages; [ hatchling ];
@@ -33,6 +36,8 @@ python3Packages.buildPythonApplication rec {
     defusedxml
   ];
 
+  pythonRelaxDeps = [ "click" ];
+
   nativeCheckInputs =
     with python3Packages;
     [
