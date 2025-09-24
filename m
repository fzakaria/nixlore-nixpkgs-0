From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: make availability warnings into errors
Date: Wed, 24 Sep 2025 20:33:25 +0000
Message-ID: <445119.rc2377013190@nixpkgs.nixlore.dev>
In-Reply-To: <445119@nixpkgs.nixlore.dev>
References: <445119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445119#discussion_r2377013190
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/wrapper-common/darwin-sdk-setup.bash b/pkgs/build-support/wrapper-common/darwin-sdk-setup.bash
> @@ -13,4 +13,10 @@ if [[ "@darwinMinVersion@" ]]; then
> [...]
>      # but compilers expect it to point to the absolute path.
>      export SDKROOT="$DEVELOPER_DIR/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk"
> +
> +    # The default Darwin SDK is typically a newer version than the minimum version. Ensure that missing
> +    # availability checks do not allow newer features than the deployment target to be used.
> +    if [[ "@isClang@" && "${allowUnguardedAvailability-}" = 1 ]]; then
> +      NIX_CFLAGS_COMPILE_@suffixSalt@+=" -Werror=unguarded-availability -Werror=unguarded-availability-new"
> +    fi

A few things about approach here:

1. We only need `-Werror=unguarded-availability` here; it [implies the same for `unguarded-availability-new`](https://clang.llvm.org/docs/DiagnosticsReference.html#wunguarded-availability):

   ```
   shion:/v/f/1/j/T/tmp.SpXWUgTR9d
   ❭ cat test.c
   #include <dispatch/dispatch.h>

   int main() {
       dispatch_allow_send_signals(0);
   }

   shion:/v/f/1/j/T/tmp.SpXWUgTR9d
   ❭ clang --target=arm64-apple-macosx14.0.0 -Werror=unguarded-availability test.c
   test.c:4:5: error: 'dispatch_allow_send_signals' is only available on macOS 14.4 or newer [-Werror,-Wunguarded-availability-new]
       4 |     dispatch_allow_send_signals(0);
         |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~
   /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/queue.h:1800:1: note: 'dispatch_allow_send_signals' has been marked as being introduced in macOS 14.4 here, but the deployment target is macOS 14.0.0
    1800 | dispatch_allow_send_signals(int preserve_signum);
         | ^
   test.c:4:5: note: enclose 'dispatch_allow_send_signals' in a __builtin_available check to silence this warning
       4 |     dispatch_allow_send_signals(0);
         |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~    
   1 error generated.
   ```
   (The difference is that `unguarded-availability-new` [only warns for APIs introduced in macOS ≥ 10.13](https://clang.llvm.org/docs/LanguageExtensions.html#objective-c-available), so the distinction is actually irrelevant to us, given our minimum version.)

2. We want this in the *before* flags, rather than the after ones. That’s because the former allows `-Wno` and `-Wno-error` to override it:

   ```
   shion:/v/f/1/j/T/tmp.SpXWUgTR9d
   ❭ clang --target=arm64-apple-macosx14.0.0 -Werror=unguarded-availability -Wno-error=unguarded-availability test.c
   test.c:4:5: warning: 'dispatch_allow_send_signals' is only available on macOS 14.4 or newer [-Wunguarded-availability-new]
       4 |     dispatch_allow_send_signals(0);
         |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~
   /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/queue.h:1800:1: note: 'dispatch_allow_send_signals' has been marked as being introduced in macOS 14.4 here, but the deployment target is macOS 14.0.0
    1800 | dispatch_allow_send_signals(int preserve_signum);
         | ^
   test.c:4:5: note: enclose 'dispatch_allow_send_signals' in a __builtin_available check to silence this warning
       4 |     dispatch_allow_send_signals(0);
         |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~    
   1 warning generated.

   shion:/v/f/1/j/T/tmp.SpXWUgTR9d
   ❭ clang --target=arm64-apple-macosx14.0.0 -Wno-error=unguarded-availability -Werror=unguarded-availability test.c
   test.c:4:5: error: 'dispatch_allow_send_signals' is only available on macOS 14.4 or newer [-Werror,-Wunguarded-availability-new]
       4 |     dispatch_allow_send_signals(0);
         |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~
   /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/queue.h:1800:1: note: 'dispatch_allow_send_signals' has been marked as being introduced in macOS 14.4 here, but the deployment target is macOS 14.0.0
    1800 | dispatch_allow_send_signals(int preserve_signum);
         | ^
   test.c:4:5: note: enclose 'dispatch_allow_send_signals' in a __builtin_available check to silence this warning
       4 |     dispatch_allow_send_signals(0);
         |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~    
   1 error generated.
   ```
   This is good because it means there’s an upstreamable solution here: something like MoltenVK that takes care of its own availability checks can set `-Wno-unguarded-availability` to knowingly silence the irrelevant warnings and avoid requiring adjustment in Nixpkgs.

   If we do it like that, we also don’t need `allowUnguardedAvailability`, because `env.NIX_CFLAGS_COMPILE = "-Wno-error=unguarded-availability";` works as a workaround – which is nice, because it points to the upstreamable things. Happily, a blanket `-Wno-error` doesn’t override it, so it’s still safe to do it like this.

   It’d be especially nice since this could just go in the `cc-cflags-before` file as a result, rather than needing special logic – we could put it in the `extraBuildCommands` in `pkgs/development/compilers/llvm/common/default.nix`, say? Or just in `pkgs/build-support/cc-wrapper/default.nix`.

I’m happy to run a bootstrap to verify this to save you the work if you agree it makes sense, since I’m doing a bunch of bootstraps lately anyway :)
