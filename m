From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tf: init at 2.11.1
Date: Sat, 13 Sep 2025 09:22:58 +0000
Message-ID: <442480.rc2346198472@nixpkgs.nixlore.dev>
In-Reply-To: <442480.patch.7f1c48cc9c28@nixpkgs.nixlore.dev>
References: <442480@nixpkgs.nixlore.dev> <442480.patch.7f1c48cc9c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442480#discussion_r2346198472
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tf/package.nix b/pkgs/by-name/tf/tf/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

Let replace the `rec` construct by a `finalAttrs` as this also more flexibility, notably with overrides:
```suggestion
buildGoModule (finalAttrs: {
```
- #315337
