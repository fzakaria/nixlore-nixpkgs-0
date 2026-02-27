From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Fri, 27 Feb 2026 09:50:52 +0000
Message-ID: <489526.rc2863480466@nixpkgs.nixlore.dev>
In-Reply-To: <489526.rc2861348574@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev> <489526.rc2861348574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#discussion_r2863480466
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/librusty_v8.nix b/pkgs/by-name/de/deno/librusty_v8.nix
> @@ -1,12 +1,145 @@
> [...]
> +    "--skip=ui"
> +    "--skip=scope"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cp target/*/release/gn_out/obj/librusty_v8.a $out

You should still use `stdenv.hostPlatform.extensions.staticLibrary` (same above in postBuild
