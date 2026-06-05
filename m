From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Fri, 05 Jun 2026 10:49:52 +0000
Message-ID: <528074.rc3362135423@nixpkgs.nixlore.dev>
In-Reply-To: <528074.patch.b4e0d9b9dbf5@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev> <528074.patch.b4e0d9b9dbf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#discussion_r3362135423
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/make-rustc-chain.nix b/pkgs/development/compilers/rust/make-rustc-chain.nix
> @@ -0,0 +1,166 @@
> [...]
> +# mrustc (a C++ Rust compiler) builds a minimal rustc 1.90.0; that compiler then
> +# builds rustc 1.90.0 from source, which bootstraps 1.91.1, and so on up to the
> +# version used at the current rust path (1.96.0). No prebuilt rustc binary is
> +# ever downloaded — the resulting compiler's closure contains no binaryNativeCode
> +# rust toolchain.
> +#
> +# Each link reuses ./default.nix (and thus ./rustc.nix) exactly as the normal,
> +# binary-bootstrapped compiler does, except:

This comment assumes the existing toolchain is "the normal", which assumes the binary-bootstrapped compiler remains "the normal" and that people are familiar with the current state of affairs.

I'd prefer this to say something like "This is distinct from using a binary-bootstraped compiler, as was the case until at least Nixpkgs 26.05, as:" (Not convinced by that exact wording, but hopefully the idea is clear…)
