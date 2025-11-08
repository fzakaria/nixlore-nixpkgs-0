From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sat, 08 Nov 2025 21:07:48 +0000
Message-ID: <459868.rc2507156257@nixpkgs.nixlore.dev>
In-Reply-To: <459868.patch.f26157ad48fc@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.patch.f26157ad48fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2507156257
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baballonia/package.nix b/pkgs/by-name/ba/baballonia/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  opencvsharp,
> +  lib,
> +  buildDotnetModule,
> +  dotnetCorePackages,
> +  fetchFromGitHub,
> +}:
> +let
> +  internal = builtins.fetchurl {

You should use `pkgs.fetchurl` instead, to avoid the pure eval error we can see in the CI. Make sure to add `fetchurl` to the args list above

```suggestion
  internal = fetchurl {
```
