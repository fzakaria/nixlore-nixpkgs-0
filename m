From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/30] sudachi-rs: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:52 +0000
Message-ID: <591897.patch.da8cc8c61920@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/da8cc8c6192022ba3365e6b1cf1e3ce259780f0b
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/su/sudachi-rs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/sudachi-rs/package.nix b/pkgs/by-name/su/sudachi-rs/package.nix
index 9bb716adda66..9a23c8f2a5f6 100644
--- a/pkgs/by-name/su/sudachi-rs/package.nix
+++ b/pkgs/by-name/su/sudachi-rs/package.nix
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
       set -eu -o pipefail
       nix-update sudachi-rs
-      nix-update --version=skip python3Packages.sudachipy
+      nix-update --version=skip --no-src python3Packages.sudachipy
     '';
     tests = {
       # detects an error that sudachidict is not found
