From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stash-clipboard: create symlinks by default
Date: Fri, 17 Jul 2026 17:16:42 +0000
Message-ID: <542997.patch.d16f41790179@nixpkgs.nixlore.dev>
In-Reply-To: <542997@nixpkgs.nixlore.dev>
References: <542997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542997/commits/d16f417901796e2055a8b21b4a246eebf23f0caa
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash-clipboard/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/st/stash-clipboard/package.nix b/pkgs/by-name/st/stash-clipboard/package.nix
index cc2776327e1d..591130116460 100644
--- a/pkgs/by-name/st/stash-clipboard/package.nix
+++ b/pkgs/by-name/st/stash-clipboard/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
+  createSymlinks ? true,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stash-clipboard";
@@ -19,6 +20,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
+  postInstall = lib.optionalString createSymlinks ''
+    mkdir -p $out
+    for bin in stash-copy stash-paste wl-copy wl-paste; do
+      ln -sf $out/bin/stash $out/bin/$bin
+    done
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
