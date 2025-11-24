From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.buildRustPackage: miscelaneous modernization to unify `unpackPhase` and `cargoDeps.unpackPhase`
Date: Mon, 24 Nov 2025 20:11:43 +0000
Message-ID: <435278.c3572538333@nixpkgs.nixlore.dev>
In-Reply-To: <435278@nixpkgs.nixlore.dev>
References: <435278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435278#issuecomment-3572538333
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a new failing build and bisected to this PR, more specifically to this diff:

```diff
diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 577463a0f689..bc2372278283 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -33,6 +33,7 @@ lib.extendMkDerivation {
     "cargoUpdateHook"
     "cargoLock"
     "useFetchCargoVendor"
+    "RUSTFLAGS"
   ];
 
   extendDrvArgs =
@@ -89,6 +90,10 @@ lib.extendMkDerivation {
       true;
 
     {
+      env = {
+        RUSTFLAGS = interpolateString (args.RUSTFLAGS or "");
+      };
+
       cargoDeps =
         if cargoVendorDir != null then
           null
```

The [package](https://github.com/gepbird/nur-packages/blob/99407ef6a9961bcf2afe7fd7242bb27262a1b042/pkgs/mint-mod-manager/default.nix) sets `CARGO_TARGET_X86_64_PC_WINDOWS_GNU_RUSTFLAGS` variable. Before this change `env | grep RUSTFLAGS` results in:
```env
CARGO_TARGET_X86_64_PC_WINDOWS_GNU_RUSTFLAGS=-L /nix/store/kchvqpqwlnh0442x75bj4y7hrghv9sh9-mingw_w64-pthreads-x86_64-w64-mingw32-13.0.0/lib                                                    
```

And after the change it results in:
```env
CARGO_TARGET_X86_64_PC_WINDOWS_GNU_RUSTFLAGS=-L /nix/store/kchvqpqwlnh0442x75bj4y7hrghv9sh9-mingw_w64-pthreads-x86_64-w64-mingw32-13.0.0/lib                                                    
RUSTFLAGS=                                                                                                                                                                                      
```

This causes the first variable to be ignored and generates this error: `/nix/store/7via7kz8xlfwimvmpncf8ldda8chjpsc-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot find -l:libpthread.a: No such file or directory`
