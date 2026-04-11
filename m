From: "Garry Cairns" <garryjcairns@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerd-fonts: fix attribute name for 'm+' font to be 'mplus' (#508908)
Date: Sat, 11 Apr 2026 12:46:58 +0000
Message-ID: <508958.patch.2c7ab3b693e5@nixpkgs.nixlore.dev>
In-Reply-To: <508958@nixpkgs.nixlore.dev>
References: <508958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508958/commits/2c7ab3b693e5568bd35d8d79994e771876b77d28
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/nerd-fonts/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/nerd-fonts/default.nix b/pkgs/data/fonts/nerd-fonts/default.nix
index b1620a44c173..7078794a42b8 100644
--- a/pkgs/data/fonts/nerd-fonts/default.nix
+++ b/pkgs/data/fonts/nerd-fonts/default.nix
@@ -15,8 +15,9 @@ let
     name:
     let
       lowerName = lib.strings.toLower name;
+      sanitised = lib.strings.replaceStrings [ "+" ] [ "plus" ] lowerName;
     in
-    if builtins.match "^[[:digit:]].*" lowerName != null then "_" + lowerName else lowerName;
+    if builtins.match "^[[:digit:]].*" sanitised != null then "_" + sanitised else sanitised;
 
   convertVersion =
     version: if builtins.match "^[[:digit:]].*" version != null then "+" + version else "";
