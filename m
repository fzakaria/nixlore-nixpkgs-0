From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Sun, 22 Nov 2026 22:27:34 +0000
Message-ID: <496059.rc4660328435@nixpkgs.nixlore.dev>
In-Reply-To: <496059.rc4655793852@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.rc4655793852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r4660328435
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lanzaboote-uefi-stub/package.nix b/pkgs/by-name/la/lanzaboote-uefi-stub/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  sourceRoot = "${finalAttrs.src.name}/rust/uefi";
> +  cargoHash = "sha256-7s1K80YIuqeEw0jhkXOCOdBKEMN/2v/FWPk3X7SaBDE=";
> +
> +  # Necessary because our `cc-wrapper` doesn't understand MSVC link options.
> +  # -flavor link which will break the whole command-line processing for the ld.lld linker.
> +  RUSTFLAGS = "-C linker=${stdenv.cc.bintools}/bin/${stdenv.cc.targetPrefix}ld.lld -C linker-flavor=lld-link";
> +  # Does not support MSVC style options yet (?).

When I build with `auditable = true`, I get:

```plain
error: linking with `/nix/store/4ipfchi3rzlscgxsflxd34vvz0399fay-x86_64-unknown-uefi-llvm-binutils-wrapper-21.1.8/bin/x86_64-unknown-uefi-ld.lld` failed: exit status: 1
[...]
   = note: x86_64-unknown-uefi-ld.lld: warning: ignoring unknown argument '-u'
           x86_64-unknown-uefi-ld.lld: warning: ignoring unknown argument '-L/nix/store/33z9ldnvqasrrkzs7nkan43b617yb2yz-compiler-rt-x86_64-unknown-uefi-21.1.8/lib'
           x86_64-unknown-uefi-ld.lld: error: /build/source/rust/uefi/target/x86_64-unknown-uefi/release/deps/lanzaboote_stub_audit_data.o: unknown file type
           x86_64-unknown-uefi-ld.lld: error: could not open 'AUDITABLE_VERSION_INFO': No such file or directory
```

So seems correct to me?

I changed remove these specific lines though and disabled cargo-audit for UEFI in a central place. See the [other thread](https://github.com/NixOS/nixpkgs/pull/496059/changes#r4644381539).
