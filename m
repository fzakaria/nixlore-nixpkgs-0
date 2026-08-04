From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stookalert: drop
Date: Tue, 04 Aug 2026 21:27:13 +0000
Message-ID: <549294.rc3716307515@nixpkgs.nixlore.dev>
In-Reply-To: <549294.patch.9202af3aff90@nixpkgs.nixlore.dev>
References: <549294@nixpkgs.nixlore.dev> <549294.patch.9202af3aff90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549294#discussion_r3716307515
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stookalert/default.nix b/pkgs/development/python-modules/stookalert/default.nix
> @@ -3,20 +3,25 @@
> [...]
> +  __structuredAttrs = true;
> +  pyproject = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "38c479e2fb7668f9b37aff0f9ffdd7bfd1ee9393528f2d3d36b5911b40da70a1";
> +    pname = "stookalert";
> +    inherit (finalAttrs) version;

```suggestion
    inherit (finalAttrs) pname version;
```
see https://github.com/NixOS/nixpkgs/issues/277994#issuecomment-2318421051
