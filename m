From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] direnv: add update script
Date: Thu, 15 Oct 2026 17:21:33 +0000
Message-ID: <574532.patch.c6ee77fa4697@nixpkgs.nixlore.dev>
In-Reply-To: <574532@nixpkgs.nixlore.dev>
References: <574532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574532/commits/c6ee77fa4697cc869f5a00122aff6d542d62a353
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direnv/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
index 096de4eec6a5..772aaa3376a1 100644
--- a/pkgs/by-name/di/direnv/package.nix
+++ b/pkgs/by-name/di/direnv/package.nix
@@ -7,6 +7,7 @@
   fish,
   zsh,
   writableTmpDirAsHomeHook,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -62,6 +63,8 @@ buildGoModule (finalAttrs: {
     rm -rf "$out/share/fish"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Shell extension that manages your environment";
     longDescription = ''
