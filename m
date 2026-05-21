From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.{importJSON,importTOML}: inherit builtins to global scope
Date: Thu, 21 May 2026 19:07:43 +0000
Message-ID: <522759.patch.7f6eb89aeb12@nixpkgs.nixlore.dev>
In-Reply-To: <522759@nixpkgs.nixlore.dev>
References: <522759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522759/commits/7f6eb89aeb1220bfa25e6ad9e3290c4607d70452
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index b3c1edcfcb90..846d6cc5a1f5 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -13,7 +13,9 @@ let
     warn
     ;
   inherit (lib)
+    fromJSON
     isString
+    readFile
     ;
 in
 {
@@ -788,7 +790,7 @@ in
     importJSON :: Path -> Any
     ```
   */
-  importJSON = path: builtins.fromJSON (builtins.readFile path);
+  importJSON = path: fromJSON (readFile path);
 
   /**
     Reads a TOML file.
@@ -835,7 +837,7 @@ in
     importTOML :: Path -> Any
     ```
   */
-  importTOML = path: fromTOML (builtins.readFile path);
+  importTOML = path: fromTOML (readFile path);
 
   /**
     `warn` *`message`* *`value`*
