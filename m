From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.beets: 2.11.0 -> 2.12.0
Date: Mon, 22 Jun 2026 16:38:55 +0000
Message-ID: <534285.rc3453926731@nixpkgs.nixlore.dev>
In-Reply-To: <534285.patch.5f925d54e349@nixpkgs.nixlore.dev>
References: <534285@nixpkgs.nixlore.dev> <534285.patch.5f925d54e349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534285#discussion_r3453926731
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
> @@ -71,10 +61,11 @@ buildPythonPackage (finalAttrs: {
>      writableTmpDirAsHomeHook
>    ];
>  
> -  pytestFlags = [
> -    # This is the same as:
> -    #   -r fEs
> -    "-rfEs"
> +  disabledTests = [

I'd do something like this so that when bumping the version we don't forget to re-enable the tests:

```suggestion
  disabledTests = assert finalAttrs.version == "1.3.6" [
```
