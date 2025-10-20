From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Refactor common writing code into writeImageStream
Date: Mon, 20 Oct 2025 18:52:10 +0000
Message-ID: <453923.rc2445838654@nixpkgs.nixlore.dev>
In-Reply-To: <453923.rc2445726628@nixpkgs.nixlore.dev>
References: <453923@nixpkgs.nixlore.dev> <453923.rc2445726628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453923#discussion_r2445838654
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1412,21 +1406,38 @@ rec {
>  
>    # Wrapper around `streamNixShellImage` to build an image from the result.
>    #
> +  # Deprecated. Use `streamNixShellImage` + `writeImageStream` instead.

I'm on the fence about whether they should be deprecated at all.

While for my use-case, the `buildLayeredImage` and `buildNixShellImage` functions are problematic because they block out customization, is that a problem for the general audience?

Also, it would require the [demo on the nixos.org home page](https://nixos.org/#asciinema-demo-example_4) to be updated:.

If we go ahead with deprecation, we should certainly do it properly with the appropriate warnings.
