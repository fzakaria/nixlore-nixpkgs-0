From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Thu, 26 Feb 2026 22:24:43 +0000
Message-ID: <489526.rc2861577550@nixpkgs.nixlore.dev>
In-Reply-To: <489526.rc2861355892@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev> <489526.rc2861355892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#discussion_r2861577550
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/librusty_v8.nix b/pkgs/by-name/de/deno/librusty_v8.nix
> @@ -1,12 +1,145 @@
> [...]
> +  rustToolchain = symlinkJoin {
> +    name = "librusty_v8-rust-toolchain";
> +    paths = [
> +      rustc
> +      rust-bindgen
> +    ];
> +    postBuild = ''
> +      echo "rustc $(${rustc}/bin/rustc --version | cut -d' ' -f2)" > "$out/VERSION"

I had to use `lib.getExe'` instead.
