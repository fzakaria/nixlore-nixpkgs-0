From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: incorporate upstream changes and simplify build
Date: Wed, 28 Jan 2026 12:02:31 +0000
Message-ID: <484668.rc2736321723@nixpkgs.nixlore.dev>
In-Reply-To: <484668.patch.75473fb2dfb4@nixpkgs.nixlore.dev>
References: <484668@nixpkgs.nixlore.dev> <484668.patch.75473fb2dfb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484668#discussion_r2736321723
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -136,16 +121,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -         fzf
> -         ripgrep
> -       ]
> +       lib.makeBinPath (
> +         [
> +           ripgrep
> +         ]
> +         ++ lib.optional stdenvNoCC.hostPlatform.isDarwin sysctl

```suggestion
         ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
           sysctl
         ]
```
Nit: prefer `optionals` to `optional`. It's less likely to generate diff noise.
