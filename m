From: "Igor Rzegocki" <igor@rzegocki.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsie: 6.2.0 -> 6.3.0
Date: Wed, 02 Dec 2026 20:44:32 +0000
Message-ID: <596799.patch.ffae39d62bd4@nixpkgs.nixlore.dev>
In-Reply-To: <596799@nixpkgs.nixlore.dev>
References: <596799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596799/commits/ffae39d62bd4b3784baebe26a56e5c8d8c3323a2
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsie/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
index 1066d16bfbd9..208134efd306 100644
--- a/pkgs/by-name/wh/whatsie/package.nix
+++ b/pkgs/by-name/wh/whatsie/package.nix
@@ -6,6 +6,7 @@
   qt6,
   linkFarm,
   hunspellDictsChromium,
+  tzdata,
   dictionaries ? [
     hunspellDictsChromium.en-us
   ],
@@ -21,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "whatsie";
-  version = "6.2.0";
+  version = "6.3.0";
 
   src = fetchFromGitHub {
     owner = "keshavbhatt";
     repo = "whatsie";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-08kJolKPSzKslsUonbwUccpHuThLUCelgqfR8pksnoE=";
+    hash = "sha256-6j98vBfZMqOcl/zzp7nKlz9UIXbKhU2+GaLxhzArLjQ=";
   };
 
   buildInputs = [
@@ -49,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  nativeCheckInputs = [ tzdata ];
+
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
