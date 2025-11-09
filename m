From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dopamine: respect NIXOS_OZONE_WL
Date: Sun, 09 Nov 2025 10:14:02 +0000
Message-ID: <460013.patch.4c326a642db0@nixpkgs.nixlore.dev>
In-Reply-To: <460013@nixpkgs.nixlore.dev>
References: <460013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460013/commits/4c326a642db089e3d4413187bddb828315bd6803
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dopamine/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/do/dopamine/package.nix b/pkgs/by-name/do/dopamine/package.nix
index 50a0011e28d2..dfe44b9574d4 100644
--- a/pkgs/by-name/do/dopamine/package.nix
+++ b/pkgs/by-name/do/dopamine/package.nix
@@ -3,6 +3,7 @@
   fetchurl,
   appimageTools,
   nix-update-script,
+  makeWrapper,
 }:
 appimageTools.wrapType2 rec {
   pname = "dopamine";
@@ -13,11 +14,16 @@ appimageTools.wrapType2 rec {
     hash = "sha256-kvXan5J+rxJ/ugcEz9xytq3eQG0saWrYZjF7O1d6rTA=";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
   extraInstallCommands =
     let
       contents = appimageTools.extract { inherit pname version src; };
     in
     ''
+      wrapProgram $out/bin/${pname} \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+
       install -Dm644 ${contents}/dopamine.desktop $out/share/applications/dopamine.desktop
       substituteInPlace $out/share/applications/dopamine.desktop \
         --replace-fail 'Exec=AppRun' 'Exec=dopamine'
