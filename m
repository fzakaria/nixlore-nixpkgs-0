From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {rust-bindgen,rustPlatform.bindgenHook}: Reuse clangCompatibleConfig & explicitAbiValue from Clang cc-wrapper
Date: Sat, 21 Nov 2026 15:56:19 +0000
Message-ID: <578047.rc4653487636@nixpkgs.nixlore.dev>
In-Reply-To: <578047.patch.63ee48d8fb31@nixpkgs.nixlore.dev>
References: <578047@nixpkgs.nixlore.dev> <578047.patch.63ee48d8fb31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578047#discussion_r4653487636
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/rust-bindgen-hook.sh b/pkgs/build-support/rust/hooks/rust-bindgen-hook.sh
> @@ -6,7 +6,7 @@
> 
>  populateBindgenEnv () {
>      export LIBCLANG_PATH=@libclang@/lib
> -    BINDGEN_EXTRA_CLANG_ARGS="@targetFlag@ $(< @clang@/nix-support/cc-cflags) $(< @clang@/nix-support/libc-cflags) $(< @clang@/nix-support/libcxx-cxxflags) $NIX_CFLAGS_COMPILE"
> +    BINDGEN_EXTRA_CLANG_ARGS="@targetFlags@ $(< @clang@/nix-support/cc-cflags) $(< @clang@/nix-support/libc-cflags) $(< @clang@/nix-support/libcxx-cxxflags) $NIX_CFLAGS_COMPILE"

Not blocking or requesting changes or anything, but I am wondering out loud why this is necessary since bindgen is using the wrapped clang, so all of these args should already be supplied.
