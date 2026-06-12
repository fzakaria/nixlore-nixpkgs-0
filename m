From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 18:28:44 +0000
Message-ID: <530947.rc3405464274@nixpkgs.nixlore.dev>
In-Reply-To: <530947.patch.d1d493404142@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.patch.d1d493404142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3405464274
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -26,21 +26,17 @@ let
> [...]
>          fileset = fs.difference ../. (fs.maybeMissing ../.git);
>        };
>      in
>      {
> -      shell = treefmtEval.config.build.devShell;
> -      pkg = treefmtEval.config.build.wrapper;
> -      check = treefmtEval.config.build.check nixFilesSrc;
> +      inherit (treefmt) runtimeInputs;

I don't think we need this, as it's an empty list and can be read via the package attrs anyway.

```suggestion
```
