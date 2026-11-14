From: "Martin Kleinberger" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdrant: add missing zstd dependency
Date: Sat, 14 Nov 2026 01:08:24 +0000
Message-ID: <587920.patch.6d9643628053@nixpkgs.nixlore.dev>
In-Reply-To: <587920@nixpkgs.nixlore.dev>
References: <587920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587920/commits/6d96436280539d0c21184148bfd16cfdc589abc7
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cargo setup hook makes zstd-sys probe pkg-config for system libzstd,
so the build fails without zstd in buildInputs.

Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: Antigravity (Gemini 4 Carbon)
---
 pkgs/by-name/qd/qdrant/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qd/qdrant/package.nix b/pkgs/by-name/qd/qdrant/package.nix
index 963b8fa09411..e4ae083c6617 100644
--- a/pkgs/by-name/qd/qdrant/package.nix
+++ b/pkgs/by-name/qd/qdrant/package.nix
@@ -8,6 +8,7 @@
   openssl,
   rust-jemalloc-sys,
   rust-jemalloc-sys-unprefixed,
+  zstd,
   versionCheckHook,
   nix-update-script,
 }:
@@ -35,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     rust-jemalloc-sys
     rust-jemalloc-sys-unprefixed
+    zstd
   ];
 
   # Needed to get openssl-sys to use pkg-config.
