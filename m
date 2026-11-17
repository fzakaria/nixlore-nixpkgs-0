From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mautrix-signal: use finalAttrs
Date: Tue, 17 Nov 2026 05:45:42 +0000
Message-ID: <589341.patch.41371d67f1a7@nixpkgs.nixlore.dev>
In-Reply-To: <589341@nixpkgs.nixlore.dev>
References: <589341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589341/commits/41371d67f1a76609bd43642cbf2f709ba667704a
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-signal/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-signal/package.nix b/pkgs/by-name/ma/mautrix-signal/package.nix
index 5d904f920bea..177f289669e5 100644
--- a/pkgs/by-name/ma/mautrix-signal/package.nix
+++ b/pkgs/by-name/ma/mautrix-signal/package.nix
@@ -18,7 +18,7 @@
 let
   cppStdLib = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
 in
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "mautrix-signal";
   version = "26.11";
   tag = "v0.2611.0";
@@ -26,7 +26,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "signal";
-    inherit tag;
+    inherit (finalAttrs) tag;
     hash = "sha256-/Jr2cRjccNPmIXQQdI2Mt1izeSxTLkSTldSW/5W/9yo=";
   };
 
@@ -50,7 +50,7 @@ buildGoModule rec {
 
   ldflags = [
     "-X"
-    "main.Tag=${tag}"
+    "main.Tag=${finalAttrs.tag}"
   ];
 
   doCheck = true;
@@ -81,4 +81,4 @@ buildGoModule rec {
     ];
     mainProgram = "mautrix-signal";
   };
-}
+})
