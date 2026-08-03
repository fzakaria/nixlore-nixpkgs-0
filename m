From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 03 Aug 2026 21:12:48 +0000
Message-ID: <546306.rc3707716572@nixpkgs.nixlore.dev>
In-Reply-To: <546306.patch.a6fab829cda1@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.patch.a6fab829cda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3707716572
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e2b-code-interpreter/default.nix b/pkgs/development/python-modules/e2b-code-interpreter/default.nix
> @@ -14,38 +14,44 @@
> [...]
> +  # GitHub tags are unusable here: they point at the commit *before* the version
> +  # bump, so @e2b/code-interpreter-python@2.9.0 still has version = "2.8.1" and a
> +  # tag checkout would build a wheel whose metadata version disagrees with the one
> +  # declared above. (e2b's monorepo has since fixed this and does use the tag; the
> +  # code-interpreter repo has not.)
> +  src = fetchPypi {
> +    pname = "e2b_code_interpreter";
> +    inherit version;

```suggestion
    inherit (finalAttrs) version;
```
