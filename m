From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inshellisense: do not build against nodejs 24
Date: Mon, 05 Jan 2026 02:09:00 +0000
Message-ID: <476561.rc2660116066@nixpkgs.nixlore.dev>
In-Reply-To: <476561.patch.df64d9297ce3@nixpkgs.nixlore.dev>
References: <476561@nixpkgs.nixlore.dev> <476561.patch.df64d9297ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476561#discussion_r2660116066
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inshellisense/package.nix b/pkgs/by-name/in/inshellisense/package.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  pkgs,
>    stdenv,
>    buildNpmPackage,
>    fetchFromGitHub,

Best practice is to take only the package needed (instead of the entire package set) as an argument. This allows for easy overriding.

```suggestion
  lib,
  stdenv,
  buildNpmPackage,
  fetchFromGitHub,
  nodejs_20,
```
