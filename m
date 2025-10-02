From: "fred21O4" <67189813+fred21O4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanagawa-gtk-theme: 0-unstable-2023-07-03 -> 0-unstable-2025-09-10 needed a few changes due to upstream now using an install script
Date: Thu, 02 Oct 2025 06:05:16 +0000
Message-ID: <447907.patch.6095fb44f0b9@nixpkgs.nixlore.dev>
In-Reply-To: <447907@nixpkgs.nixlore.dev>
References: <447907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447907/commits/6095fb44f0b9022d2e2434db648348fc58943495
X-GitHub-Login: fred21O4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ka/kanagawa-gtk-theme/package.nix | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ka/kanagawa-gtk-theme/package.nix b/pkgs/by-name/ka/kanagawa-gtk-theme/package.nix
index 4f33ec40c797..9758187f783f 100644
--- a/pkgs/by-name/ka/kanagawa-gtk-theme/package.nix
+++ b/pkgs/by-name/ka/kanagawa-gtk-theme/package.nix
@@ -4,20 +4,25 @@
   fetchFromGitHub,
   gtk3,
   gtk-engine-murrine,
+  sassc,
+  tweaks ? [ ],
+  variant ? "default",
+  size ? "standard",
 }:
 stdenvNoCC.mkDerivation {
   pname = "kanagawa-gtk-theme";
-  version = "0-unstable-2023-07-03";
+  version = "0-unstable-2025-09-10";
 
   src = fetchFromGitHub {
     owner = "Fausto-Korpsvart";
     repo = "Kanagawa-GKT-Theme";
-    rev = "35936a1e3bbd329339991b29725fc1f67f192c1e";
-    hash = "sha256-BZRmjVas8q6zsYbXFk4bCk5Ec/3liy9PQ8fqFGHAXe0=";
+    rev = "36ce4c341dca01e497109f62e3ca26c9614ebefc";
+    hash = "sha256-iQbvKmHeyrNIFbuoqmX5jgmXWFjc0ZjAw4IxCOxic4k=";
   };
 
   nativeBuildInputs = [
     gtk3
+    sassc
   ];
 
   propagatedUserEnvPkgs = [
@@ -27,8 +32,13 @@ stdenvNoCC.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/themes
-    cp -a themes/* $out/share/themes
+    patchShebangs ./themes/install.sh
+    ./themes/install.sh \
+      --name Kanagawa \
+      --tweaks ${lib.concatStringsSep " " tweaks} \
+      --theme ${variant} \
+      --size ${size} \
+      --dest $out/share/themes
 
     runHook postInstall
   '';
