From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cryptpad: fix darwin build
Date: Mon, 10 Nov 2025 09:56:27 +0000
Message-ID: <460298.patch.cb5483a8061d@nixpkgs.nixlore.dev>
In-Reply-To: <460298@nixpkgs.nixlore.dev>
References: <460298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460298/commits/cb5483a8061d9f33074f9ad1d5dc50ce00cb0292
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MacOS filesystem is not case sensitive and file collisions break
hash, this should fix that problem.

Co-authored-by: eljamm <fedi.jamoussi@protonmail.ch>
---
 pkgs/by-name/cr/cryptpad/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
index 7dc45e0f3b18..6a7576478dd7 100644
--- a/pkgs/by-name/cr/cryptpad/package.nix
+++ b/pkgs/by-name/cr/cryptpad/package.nix
@@ -146,7 +146,11 @@ buildNpmPackage {
     owner = "cryptpad";
     repo = "cryptpad";
     tag = version;
-    hash = "sha256-veLtKjrk1CZe2u3MkozsPK98hyhdsWbQGUxh8oWjLXg=";
+    hash = "sha256-C5vj8vgSzR81NJhCSlY9sEoSAQs3ckeoCrChrSTTIso=";
+    # case-insensitive file results in different hash on darwin, delete to avoid collision
+    postFetch = ''
+      find $out -iname "funding.json" -delete
+    '';
   };
 
   npmDepsHash = "sha256-d/2JKGdC/tgDOo4Qr/0g83lh5gW6Varr0vkZUZe+WTA=";
