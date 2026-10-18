From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: run pre/post hooks automatically
Date: Sun, 18 Oct 2026 21:33:52 +0000
Message-ID: <570194.rc4308848859@nixpkgs.nixlore.dev>
In-Reply-To: <570194.patch.5f9cef6c2c34@nixpkgs.nixlore.dev>
References: <570194@nixpkgs.nixlore.dev> <570194.patch.5f9cef6c2c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570194#discussion_r4308848859
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
> @@ -112,9 +112,13 @@ buildPythonPackage rec {
>      # overridePythonAttrs is not available in finalAttrs.finalPackage
>      pytest = granian.overridePythonAttrs {
>        pname = "granian-with-check-phase";
> +
> +      preHook = ''
> +        runHookDone[preBuild]=1
> +      '';

perhaps this?

```suggestion
      preBuild = "";
```
