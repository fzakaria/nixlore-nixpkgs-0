From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texpresso: 0-unstable-2025-01-29 -> 0.1
Date: Thu, 28 Aug 2025 13:50:15 +0000
Message-ID: <437916.patch.e505932e78fb@nixpkgs.nixlore.dev>
In-Reply-To: <437916@nixpkgs.nixlore.dev>
References: <437916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437916/commits/e505932e78fbb4c66d005eb1644f334c0f804ca5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/let-def/texpresso/compare/c42a5912f501f180984840fa8adf9ffc09c5ac13...1f17765ddad7e1f7c0fafc100f7fca5472952dc7
---
 pkgs/by-name/te/texpresso/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/texpresso/package.nix b/pkgs/by-name/te/texpresso/package.nix
index 7e65525348fb..ddda76c43b6d 100644
--- a/pkgs/by-name/te/texpresso/package.nix
+++ b/pkgs/by-name/te/texpresso/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "texpresso";
-  version = "0-unstable-2025-01-29";
+  version = "0.1";
 
   src = fetchFromGitHub {
     owner = "let-def";
     repo = "texpresso";
-    rev = "c42a5912f501f180984840fa8adf9ffc09c5ac13";
-    hash = "sha256-T/vou7OcGtNoodCrznmjBLxg6ZAFDCjhpYgNyZaf44g=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-d+wNQIysn3hdTQnHN9MJbFOIhJQ0ml6PoeuwsryntTI=";
   };
 
   postPatch = ''
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
       #!nix-shell -i bash -p curl jq nix-update
 
       tectonic_version="$(curl -s "https://api.github.com/repos/let-def/texpresso/contents/tectonic" | jq -r '.sha')"
-      nix-update --version=branch texpresso
+      nix-update texpresso
       nix-update --version=branch=$tectonic_version texpresso.tectonic
     '';
   };
