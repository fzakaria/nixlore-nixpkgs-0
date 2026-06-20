From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awsume: migrate to pyproject
Date: Sat, 20 Jun 2026 09:29:57 +0000
Message-ID: <516129.rc3445788694@nixpkgs.nixlore.dev>
In-Reply-To: <516129.patch.a359c6be52fd@nixpkgs.nixlore.dev>
References: <516129@nixpkgs.nixlore.dev> <516129.patch.a359c6be52fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516129#discussion_r3445788694
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awsume/package.nix b/pkgs/by-name/aw/awsume/package.nix
> @@ -21,13 +22,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +  build-system = with python3Packages; [ setuptools ];
> +
>    dependencies = with python3Packages; [
>      colorama
>      boto3
>      psutil
>      pluggy
>      pyyaml

```suggestion
    pyyaml
    setuptools
```

setuptools is needed at runtime. Try running `$out/bin/awsume-configure`.
