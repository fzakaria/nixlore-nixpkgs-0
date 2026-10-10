From: "liamthexpl0rer" <119797945+liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sidequest: 0.10.42 -> 1.4.1
Date: Sat, 10 Oct 2026 16:57:19 +0000
Message-ID: <572550.patch.445ff1440628@nixpkgs.nixlore.dev>
In-Reply-To: <572550@nixpkgs.nixlore.dev>
References: <572550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572550/commits/445ff144062870189b60a95a685f9897495694fa
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sidequest/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/si/sidequest/package.nix b/pkgs/by-name/si/sidequest/package.nix
index 6dd529821df3..81c690ce8e40 100644
--- a/pkgs/by-name/si/sidequest/package.nix
+++ b/pkgs/by-name/si/sidequest/package.nix
@@ -39,14 +39,14 @@
 }:
 let
   pname = "sidequest";
-  version = "0.10.42";
+  version = "1.4.1";
 
   sidequest = stdenv.mkDerivation {
     inherit pname version;
 
     src = fetchurl {
       url = "https://github.com/SideQuestVR/SideQuest/releases/download/v${version}/SideQuest-${version}.tar.xz";
-      hash = "sha256-YZp7OAjUOXepVv5dPhh9Q2HicUKjSOGfhrWyMKy2gME=";
+      hash = "sha256-R0jE3sr3QRBffGiVE1oNaYmg0irHVmS67Bb/WOLP5I4=";
     };
 
     nativeBuildInputs = [
@@ -74,9 +74,7 @@ let
       mkdir -p "$out/libexec" "$out/bin"
       cp --recursive . "$out/libexec/sidequest"
       ln -s "$out/libexec/sidequest/sidequest" "$out/bin/sidequest"
-      for size in 16 24 32 48 64 128 256 512 1024; do
-        install -D --mode=0644 resources/app.asar.unpacked/build/icons/''${size}x''${size}.png $out/share/icons/hicolor/''${size}x''${size}/apps/sidequest.png
-      done
+      install -Dm644 resources/icon.png $out/share/icons/hicolor/512x512/apps/sidequest.png
 
       runHook postInstall
     '';
