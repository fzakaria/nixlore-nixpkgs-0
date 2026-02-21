From: "Mitchell Skaggs" <skaggsm333@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waylandpp: don't wrap `env.FONTCONFIG_FILE` string in list
Date: Sat, 21 Feb 2026 00:12:46 +0000
Message-ID: <492622.patch.b304e9190932@nixpkgs.nixlore.dev>
In-Reply-To: <492622@nixpkgs.nixlore.dev>
References: <492622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492622/commits/b304e9190932fbf1c7d6a7b8921140e72d0afc99
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `FONTCONFIG_FILE` attribute is of type list.`

Co-authored-by: jopejoe1 <jopejoe1@missing.ninja>
---
 pkgs/development/libraries/waylandpp/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/waylandpp/default.nix b/pkgs/development/libraries/waylandpp/default.nix
index 61ac0a51cfdc..d1ddfa6cbc07 100644
--- a/pkgs/development/libraries/waylandpp/default.nix
+++ b/pkgs/development/libraries/waylandpp/default.nix
@@ -34,9 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Complains about not being able to find the fontconfig config file otherwise
-  env.FONTCONFIG_FILE = lib.optional docSupport (makeFontsConf {
-    fontDirectories = [ ];
-  });
+  env = lib.optionalAttrs docSupport {
+    FONTCONFIG_FILE = makeFontsConf {
+      fontDirectories = [ ];
+    };
+  };
 
   nativeBuildInputs = [
     cmake
