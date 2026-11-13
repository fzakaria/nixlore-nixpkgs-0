From: "Harry Maclean" <harry@hmac.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgdog: fix build
Date: Fri, 13 Nov 2026 15:01:51 +0000
Message-ID: <587719.patch.d1390237e2a4@nixpkgs.nixlore.dev>
In-Reply-To: <587719@nixpkgs.nixlore.dev>
References: <587719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587719/commits/d1390237e2a433f2b1d0c5767efbaad20f422cc5
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes this build error:

```
Path to `jemalloc` in
`JEMALLOC_OVERRIDE=nixpkgs.TEm6/use/system/library/lib/libjemalloc` does
not exist
```
---
 pkgs/by-name/pg/pgdog/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pg/pgdog/package.nix b/pkgs/by-name/pg/pgdog/package.nix
index 0e783cdb80e2..17bfe022a968 100644
--- a/pkgs/by-name/pg/pgdog/package.nix
+++ b/pkgs/by-name/pg/pgdog/package.nix
@@ -11,6 +11,7 @@
   pkg-config,
   readline,
   rustPlatform,
+  rust-jemalloc-sys-unprefixed,
   useMoldLinker,
   versionCheckHook,
   withMold ? with clangStdenv.hostPlatform; isLinux,
@@ -57,6 +58,7 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
     openssl
     readline
     zlib
+    rust-jemalloc-sys-unprefixed
   ];
 
   # Several tests rely on networking
