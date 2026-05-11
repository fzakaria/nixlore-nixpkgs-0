From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] lib.strings.splitString: use builtins from global scope
Date: Mon, 11 May 2026 17:27:41 +0000
Message-ID: <519085.patch.9ff4fe0e9394@nixpkgs.nixlore.dev>
In-Reply-To: <519085@nixpkgs.nixlore.dev>
References: <519085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085/commits/9ff4fe0e9394f47391c8fc99a38a1c8e7f10147c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are all already inherited.
---
 lib/strings.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 747d15d119c0..9268f6453820 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1742,9 +1742,7 @@ rec {
   splitString =
     sep: s:
     let
-      splits = builtins.filter builtins.isString (
-        builtins.split (escapeRegex (toString sep)) (toString s)
-      );
+      splits = filter isString (split (escapeRegex (toString sep)) (toString s));
     in
     map (addContextFrom s) splits;
 
