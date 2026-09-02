From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: add missing pn/pnx bin aliases
Date: Wed, 02 Sep 2026 18:56:34 +0000
Message-ID: <558475.rc3917592627@nixpkgs.nixlore.dev>
In-Reply-To: <558475.patch.ca6142471001@nixpkgs.nixlore.dev>
References: <558475@nixpkgs.nixlore.dev> <558475.patch.ca6142471001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558475#discussion_r3917592627
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
> @@ -65,6 +65,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        cp -R . $out/libexec/pnpm
>        ln -s $out/libexec/pnpm/bin/pnpm.${ext} $out/bin/pnpm
>        ln -s $out/libexec/pnpm/bin/pnpx.${ext} $out/bin/pnpx
> +      ln -s $out/libexec/pnpm/bin/pnpm.${ext} $out/bin/pn
> +      ln -s $out/libexec/pnpm/bin/pnpx.${ext} $out/bin/pnx

I think I would point these at the other binaries in the same directory instead:

```suggestion
      ln -s pnpm $out/bin/pn
      ln -s pnpx $out/bin/pnx
```
