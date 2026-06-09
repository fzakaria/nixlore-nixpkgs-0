From: "Adam Rizkalla" <ajarizzo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] zenoh-c: 1.4.0 -> 1.9.0
Date: Tue, 09 Jun 2026 19:43:06 +0000
Message-ID: <530057.patch.4071a4246112@nixpkgs.nixlore.dev>
In-Reply-To: <530057@nixpkgs.nixlore.dev>
References: <530057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530057/commits/4071a42461127a64417867340747f68fe32d0cad
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Adam Rizkalla <ajarizzo@gmail.com>
(cherry picked from commit 673fa5e9635453ede128408fe73dd098435e8a7a)
---
 pkgs/by-name/ze/zenoh-c/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-c/package.nix b/pkgs/by-name/ze/zenoh-c/package.nix
index 39286f61322c..1df4eaac5ac4 100644
--- a/pkgs/by-name/ze/zenoh-c/package.nix
+++ b/pkgs/by-name/ze/zenoh-c/package.nix
@@ -10,18 +10,20 @@
 
 stdenv.mkDerivation rec {
   pname = "zenoh-c";
-  version = "1.4.0"; # nixpkgs-update: no auto update
+  version = "1.9.0"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh-c";
-    tag = version;
-    hash = "sha256-Mn3diwJgMkYXP9Dn5AqquN1UJ+P+b4QadiXqzzYZK+o=";
+    # tag = version;
+    # Use 1.9.0 PR merge commit with up-to-date Cargo.lock file
+    rev = "8858e129271f4e05bb34d8ae6df3f3d221ef5299";
+    hash = "sha256-rNvtFFM9tRttuBAIrpaYTadFcUe1El7q5t7PNnMEJXA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src pname version;
-    hash = "sha256-Z9xKC7svGPSuQm4KCKOfGAFOdWgSjBK+/LFT3rAebTg=";
+    hash = "sha256-7xWu9wgZqDzd60buMnF9B6Y5LRkG5C2JWiG7VwgSCvU=";
   };
 
   outputs = [
