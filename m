From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Mon, 08 Dec 2025 23:48:52 +0000
Message-ID: <460845.rc2600541735@nixpkgs.nixlore.dev>
In-Reply-To: <460845.rc2590608257@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.rc2590608257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r2600541735
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/boot.nix b/pkgs/development/compilers/microhs/boot.nix
> @@ -0,0 +1,50 @@
> [...]
> +    mkdir -p "$out/bin" "$out/share/microhs-hugs"
> +    cp -r . "$out/share/microhs-hugs/src"
> +
> +    {
> +      printf ${lib.escapeShellArg ''
> +        #!${runtimeShell}
> +        s='%s/share/microhs-hugs/src'
> +        exec ${hugs}/bin/runhugs "+P$s/hugs:$s/src:$s/paths:{Hugs}/packages/*:hugs/obj" -98 +o +w -h100m "$s/hugs/Main.hs" "$@"

I have no experience yet with microhs, but I was keeping an eye on it for future experiments, so I appreciate getting it properly supported in nixpkgs. So maybe this is a silly question, but why is hugs involved at all? According to the MicroHS docs "Also note that there is no need to have a Haskell compiler to run MicroHs. All you need is a C compiler, and MicroHs can bootstrap, given the included combinator file." . Seems like a cleaner way to bootstrap?
