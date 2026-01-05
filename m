From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin-desktop: Fix build issues with GCC 15
Date: Mon, 05 Jan 2026 18:51:04 +0000
Message-ID: <477239.patch.40a89158ab89@nixpkgs.nixlore.dev>
In-Reply-To: <477239@nixpkgs.nixlore.dev>
References: <477239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477239/commits/40a89158ab89186e29790ec868278a45f7b475c8
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
index 1deeead2d880..6f9f6d66f992 100644
--- a/pkgs/by-name/at/atuin-desktop/package.nix
+++ b/pkgs/by-name/at/atuin-desktop/package.nix
@@ -62,6 +62,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env = {
     # Used upstream: https://github.com/atuinsh/desktop/blob/6ddebdf66c70042defe5587f7f6c433f889b9ef4/.envrc#L1
     NODE_OPTIONS = "--max-old-space-size=6144";
+
+    # TMP: Fix build failure with GCC 15.
+    NIX_CFLAGS_COMPILE = "-std=gnu17";
   };
 
   # Otherwise tauri will look for a private key we don't have.
