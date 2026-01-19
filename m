From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qcodes: 0.53.0 -> 0.54.4
Date: Mon, 19 Jan 2026 16:40:08 +0000
Message-ID: <481579.rc2705476425@nixpkgs.nixlore.dev>
In-Reply-To: <481579.patch.38b950f3c00b@nixpkgs.nixlore.dev>
References: <481579@nixpkgs.nixlore.dev> <481579.patch.38b950f3c00b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481579#discussion_r2705476425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txaio/default.nix b/pkgs/development/python-modules/txaio/default.nix
> @@ -1,54 +1,38 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-2MA9yoI1Fcm8qSDfM1BJI65U8tq/R2zFqe1cwWke1oc=";
> +  src = fetchFromGitHub {
> +    owner = "crossbario";
> +    repo = "txaio";
> +    tag = "v${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";

```suggestion
    tag = "v${builtins.replaceString "." "_" finalAttrs.version}";
```
