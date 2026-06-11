From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Thu, 11 Jun 2026 15:09:33 +0000
Message-ID: <529920.rc3397030593@nixpkgs.nixlore.dev>
In-Reply-To: <529920.rc3391230977@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.rc3391230977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3397030593
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -0,0 +1,87 @@
> [...]
> +      __structuredAttrs = true;
> +      strictDeps = true;
> +
> +      ldflags =
> +        ldflags
> +        ++ (
> +          let
> +            versionFlag = "${src.githubBase}/${src.owner}/${src.repo}/version";

`finalAttrs` is basically a replacement for `rec`. You get access to the "final" attributes after overrides and all other layers of derivation building (in this case `buildGoModule` and `mkDerivation`). Your `prevAttrs` are really just the function arguments, they do not some from some fix-point.
