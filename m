From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Sat, 03 Oct 2026 05:11:06 +0000
Message-ID: <566996.rc4171797548@nixpkgs.nixlore.dev>
In-Reply-To: <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4171797548
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,402 @@
> [...]
> +        autoPatchelf -- "$out"
> +      )
> +    '';
> +
> +    # Via wrapGAppsHook3, not makeWrapperArgs: with __structuredAttrs a
> +    # makeWrapperArgs bash array reaches makeWrapper unsplit, so the prefix
> +    # never lands in the wrapper.
> +    preFixup = ''

Move that in front of `postFixup`.
