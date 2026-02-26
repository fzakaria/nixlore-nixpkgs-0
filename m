From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Thu, 26 Feb 2026 21:35:48 +0000
Message-ID: <489526.rc2861400513@nixpkgs.nixlore.dev>
In-Reply-To: <489526.rc2861347737@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev> <489526.rc2861347737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#discussion_r2861400513
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/librusty_v8.nix b/pkgs/by-name/de/deno/librusty_v8.nix
> @@ -1,12 +1,145 @@
> [...]
> +  };
> +
> +  checkFlags = [
> +    "--skip=scope::tests::deref_types"
> +    "--skip=tests::clear_all_context_slots"
> +    "--skip=ui"
> +    "--skip=scope"
> +  ];

I'm not really sure why they fail. I assume because we use a newer rustc version (upstream: [1.89.0](https://github.com/denoland/rusty_v8/blob/main/rust-toolchain.toml#L2); we: 1.93.0).
I try again ignoring the first two skips.
The [ui tests](https://github.com/denoland/rusty_v8/blob/main/tests/test_ui.rs) are trybuild compile_fail tests that match compiler error outputs. These don't match for us, apparently because of whitespace characters...
The scope tests are actually doctests.
