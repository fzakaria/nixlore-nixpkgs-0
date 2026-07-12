From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib: re-export every builtins
Date: Sun, 12 Jul 2026 15:47:13 +0000
Message-ID: <541081.patch.0e4963b93353@nixpkgs.nixlore.dev>
In-Reply-To: <541081@nixpkgs.nixlore.dev>
References: <541081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541081/commits/0e4963b93353a455aa9a7e7ef4b9f3b975a02538
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 751738a98965..982f6762e9d0 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -47,7 +47,8 @@ let
     let
       callLibs = file: import file { lib = self; };
     in
-    {
+    builtins
+    // {
 
       # often used, or depending on very little
       trivial = callLibs ./trivial.nix;
@@ -108,21 +109,6 @@ let
       # flakes
       flakes = callLibs ./flakes.nix;
 
-      inherit (builtins)
-        getContext
-        hasContext
-        convertHash
-        hashString
-        parseDrvName
-        placeholder
-        fromJSON
-        fromTOML
-        toFile
-        toJSON
-        toString
-        toXML
-        tryEval
-        ;
       inherit (self.trivial)
         id
         const
