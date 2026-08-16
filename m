From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] zenoh-c: 1.9.0 -> 1.10.0
Date: Sun, 16 Aug 2026 20:18:09 +0000
Message-ID: <553427.patch.8e758d1414eb@nixpkgs.nixlore.dev>
In-Reply-To: <553427@nixpkgs.nixlore.dev>
References: <553427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553427/commits/8e758d1414ebd250d59afcf2ed62ab6343ea12ef
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh-c/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-c/package.nix b/pkgs/by-name/ze/zenoh-c/package.nix
index 97bf0fed78ac..9c1acd9c654e 100644
--- a/pkgs/by-name/ze/zenoh-c/package.nix
+++ b/pkgs/by-name/ze/zenoh-c/package.nix
@@ -10,20 +10,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenoh-c";
-  version = "1.9.0"; # nixpkgs-update: no auto update
+  version = "1.10.0"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh-c";
-    # tag = version;
-    # Use 1.9.0 PR merge commit with up-to-date Cargo.lock file
-    rev = "8858e129271f4e05bb34d8ae6df3f3d221ef5299";
-    hash = "sha256-rNvtFFM9tRttuBAIrpaYTadFcUe1El7q5t7PNnMEJXA=";
+    tag = finalAttrs.version;
+    hash = "sha256-p16dbXgPcRcvu+N7OLSVWqFI8JfCWvzLA1iovWqEVSE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-7xWu9wgZqDzd60buMnF9B6Y5LRkG5C2JWiG7VwgSCvU=";
+    hash = "sha256-6eDQBXTdA4CwWT3IKFq2RvOfOt3rq4RZrqn0Q6FWRgc=";
   };
 
   outputs = [
