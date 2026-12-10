From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenity: enable strictDeps, enable structuredAttrs
Date: Thu, 10 Dec 2026 12:28:00 +0000
Message-ID: <600323.patch.b123ad9f4e81@nixpkgs.nixlore.dev>
In-Reply-To: <600323@nixpkgs.nixlore.dev>
References: <600323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600323/commits/b123ad9f4e815416aadd7ad622531520f811d88a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenity/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ze/zenity/package.nix b/pkgs/by-name/ze/zenity/package.nix
index b121ed663d6c..a398d9a9707c 100644
--- a/pkgs/by-name/ze/zenity/package.nix
+++ b/pkgs/by-name/ze/zenity/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
   ];
 
+  strictDeps = true;
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "zenity";
@@ -47,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     mainProgram = "zenity";
     description = "Tool to display dialogs from the commandline and shell scripts";
