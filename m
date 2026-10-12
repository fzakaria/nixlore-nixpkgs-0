From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] treewide: transition away from unittestFlagsArray
Date: Mon, 12 Oct 2026 23:16:20 +0000
Message-ID: <572090.rc4253162772@nixpkgs.nixlore.dev>
In-Reply-To: <572090.patch.0ce4130294b4@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev> <572090.patch.0ce4130294b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090#discussion_r4253162772
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macs2/package.nix b/pkgs/by-name/ma/macs2/package.nix
> @@ -7,14 +7,14 @@
> [...]
>    pname = "macs2";
>    version = "2.2.9.1";
>    pyproject = true;
>  
>    src = fetchPypi {
> -    pname = lib.toUpper pname;
> -    inherit version;
> +    pname = lib.toUpper finalAttrs.pname;

`fetchPypi`'s `pname` argument is part of the URL like `fetchFromGitHub`'s `repo` that does not mean to be overridden together with `finalAttrs.pname`.
Don't refer to `finalAttrs.pname` here.

(It was a bad design choise to call it `pname`.)

See [Using fixed-point arguments - Python - Languages and Frameworks - Nixpkgs Reference Manual](https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-fixed-point-arguments)

```suggestion
    pname = "MACS2";
```
