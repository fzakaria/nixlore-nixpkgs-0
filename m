From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stash-clipboard: fix build with system libraries
Date: Mon, 09 Nov 2026 14:23:28 +0000
Message-ID: <585497.patch.7ac3d9962c3f@nixpkgs.nixlore.dev>
In-Reply-To: <585497@nixpkgs.nixlore.dev>
References: <585497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585497/commits/7ac3d9962c3fe45fc512982c2115238da2ff5ebe
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash-clipboard/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/stash-clipboard/package.nix b/pkgs/by-name/st/stash-clipboard/package.nix
index 272ae8b53f87..9e94199a99c2 100644
--- a/pkgs/by-name/st/stash-clipboard/package.nix
+++ b/pkgs/by-name/st/stash-clipboard/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
+  sqlite,
   createSymlinks ? true,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -20,6 +21,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
+  buildInputs = [ sqlite ];
+
   postInstall = lib.optionalString createSymlinks ''
     mkdir -p $out
     for bin in stash-copy stash-paste wl-copy wl-paste; do
