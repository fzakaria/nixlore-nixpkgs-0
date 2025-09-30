From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/48] lib/types: refactor shellPackage
Date: Tue, 30 Sep 2025 17:02:57 +0000
Message-ID: <447536.patch.73a284a69693@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/73a284a696939436ee65e856aa8e3147b07d6806
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index a402cdd343d5..cb9e0b943fc0 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -710,9 +710,11 @@ let
             res;
       };
 
-      shellPackage = package // {
-        check = x: isDerivation x && hasAttr "shellPath" x;
-      };
+      shellPackage = package.extend (
+        final: prev: {
+          check = x: isDerivation x && hasAttr "shellPath" x;
+        }
+      );
 
       pkgs = addCheck (
         unique { message = "A Nixpkgs pkgs set can not be merged with another pkgs set."; } attrs
