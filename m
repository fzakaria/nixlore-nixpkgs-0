From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sxbar: fix default config path and license
Date: Sat, 21 Nov 2026 06:41:10 +0000
Message-ID: <591188.patch.c04874b5cdff@nixpkgs.nixlore.dev>
In-Reply-To: <591188@nixpkgs.nixlore.dev>
References: <591188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591188/commits/c04874b5cdffe0781046014cf593a8d8d6ef92a9
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sx/sxbar/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sx/sxbar/package.nix b/pkgs/by-name/sx/sxbar/package.nix
index c9a4ecdc388d..2113edcac794 100644
--- a/pkgs/by-name/sx/sxbar/package.nix
+++ b/pkgs/by-name/sx/sxbar/package.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation {
     hash = "sha256-wAOTUUpMAnnvFOQKgs7BCAg+CurrpY1bQL8hW3DMPps=";
   };
 
+  postPatch = ''
+    substituteInPlace src/parser.c \
+      --replace-fail '"/usr/local/share/sxbarc"' "\"$out/share/sxbarc\""
+  '';
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
@@ -39,7 +44,7 @@ stdenv.mkDerivation {
   meta = {
     description = "The simple, yet powerful, status bar for Xorg";
     homepage = "https://github.com/uint23/sxbar";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ r1w1s1 ];
     mainProgram = "sxbar";
     platforms = lib.platforms.linux;
