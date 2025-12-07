From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Sun, 07 Dec 2025 02:41:02 +0000
Message-ID: <460845.rc2595842988@nixpkgs.nixlore.dev>
In-Reply-To: <460845.rc2590608257@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.rc2590608257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r2595842988
X-GitHub-Login: AlexandreTunstall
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

I forgot that `makeWrapper` could prepend arguments. I will try it out.

> could we instead just build a binary using hugs?

I'm not sure I understand the question. Do you mean skipping the stage 1 build?
