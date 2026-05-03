From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] deno: Drop unneeded build flag
Date: Sun, 03 May 2026 20:55:35 +0000
Message-ID: <516229.patch.5ca96a0345d7@nixpkgs.nixlore.dev>
In-Reply-To: <516229@nixpkgs.nixlore.dev>
References: <516229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516229/commits/5ca96a0345d796f0b05c2587360de4a55ade5501
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build flag is not exposed by GN, hence it cannot actually be set. I
originally thought it is needed so that the rust parts after enabling
the temporal api can be successfully built.
---
 pkgs/by-name/de/deno/rusty-v8/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
index ee70ced5226a..c93f2117b36b 100644
--- a/pkgs/by-name/de/deno/rusty-v8/default.nix
+++ b/pkgs/by-name/de/deno/rusty-v8/default.nix
@@ -132,7 +132,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "rustc_version=\"${rustc.version}\""
         "rust_sysroot_absolute=\"${rustToolchain}\""
         "rust_bindgen_root=\"${rustToolchain}\""
-        "use_chromium_rust_toolchain=true"
         # To accomodate our newer rustc compiler
         "removed_rust_stdlib_libs=[\"adler\"]"
         "added_rust_stdlib_libs=[\"adler2\"]"
