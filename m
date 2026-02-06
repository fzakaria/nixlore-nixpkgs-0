From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive*: set pname and version
Date: Fri, 06 Feb 2026 14:21:00 +0000
Message-ID: <487432.rc2774394297@nixpkgs.nixlore.dev>
In-Reply-To: <487432.patch.8e0c1ac0c74d@nixpkgs.nixlore.dev>
References: <487432@nixpkgs.nixlore.dev> <487432.patch.8e0c1ac0c74d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487432#discussion_r2774394297
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
> @@ -47,6 +49,9 @@ lib.fix (
>        args:
>        (buildEnv (
>          {
> +          pname = name;
> +          version = "0-unstable-${version.year}-${version.month}-${version.day}";

`texliveYear` is pretty much the same as what we use for version in other packages.

```suggestion
          version = "${version.texliveYear}-unstable-${version.year}-${version.month}-${version.day}";
```
