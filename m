From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-source.electron_37: remove, electron_37-bin: mark as insecure
Date: Thu, 29 Jan 2026 10:54:25 +0000
Message-ID: <485007.rc2741064661@nixpkgs.nixlore.dev>
In-Reply-To: <485007.patch.6a1e96ddafdb@nixpkgs.nixlore.dev>
References: <485007@nixpkgs.nixlore.dev> <485007.patch.6a1e96ddafdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485007#discussion_r2741064661
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -497,12 +497,7 @@ let
> [...]
> -      # Partial revert of https://github.com/chromium/chromium/commit/3687976b0c6d36cf4157419a24a39f6770098d61
> -      # allowing us to use our rustc and our clang.
> -      ./patches/chromium-129-rust.patch
> -    ]
> -    ++ lib.optionals (versionRange "140" "141") [
> +    ++ lib.optionals (!chromiumVersionAtLeast "141") [
>        # Rebased variant of the patch above due to
>        # https://chromium-review.googlesource.com/c/chromium/src/+/6665907

"Rebased variant of the patch above" stops making sense if you remove the patch and its comment right above.

Additionally, you can keep the `versionRange "140" "141"`, as only the upper range of `versionRange` emits a warning when setting the toggle from #397695 to `true`.

```diff
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 9a3e82ae5e16..6b64fa1b6686 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -497,9 +497,9 @@ let
       # Started failing to apply with M142, but this is no longer needed anyway.
       ./patches/chromium-126-llvm-17.patch
     ]
-    ++ lib.optionals (!chromiumVersionAtLeast "141") [
-      # Rebased variant of the patch above due to
-      # https://chromium-review.googlesource.com/c/chromium/src/+/6665907
+    ++ lib.optionals (versionRange "140" "141") [
+      # Partial revert of https://github.com/chromium/chromium/commit/3687976b0c6d36cf4157419a24a39f6770098d61
+      # allowing us to use our rustc and our clang.
       ./patches/chromium-140-rust.patch
     ]
     ++ lib.optionals (chromiumVersionAtLeast "141") [
```

Edit: `patches/chromium-129-rust.patch` is no longer referenced and should get removed:

```diff
diff --git a/pkgs/applications/networking/browsers/chromium/patches/chromium-129-rust.patch b/pkgs/applications/networking/browsers/chromium/patches/chromium-129-rust.patch
deleted file mode 100644
index 1fe0c7f87324..000000000000
--- a/pkgs/applications/networking/browsers/chromium/patches/chromium-129-rust.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index 45086d6838cac..81132ad8ecb31 100644
---- a/build/config/compiler/BUILD.gn
-+++ b/build/config/compiler/BUILD.gn
-@@ -1727,16 +1727,6 @@ config("runtime_library") {
-     configs += [ "//build/config/c++:runtime_library" ]
-   }
- 
--  # Rust and C++ both provide intrinsics for LLVM to call for math operations. We
--  # want to use the C++ intrinsics, not the ones in the Rust compiler_builtins
--  # library. The Rust symbols are marked as weak, so that they can be replaced by
--  # the C++ symbols. This config ensures the C++ symbols exist and are strong in
--  # order to cause that replacement to occur by explicitly linking in clang's
--  # compiler-rt library.
--  if (is_clang && !is_nacl && !is_cronet_build) {
--    configs += [ "//build/config/clang:compiler_builtins" ]
--  }
--
-   # TODO(crbug.com/40570904): Come up with a better name for is POSIX + Fuchsia
-   # configuration.
-   if (is_posix || is_fuchsia) {

```
