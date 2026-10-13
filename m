From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opytimark: 1.0.8 -> 3.0.2, unbreak
Date: Tue, 13 Oct 2026 19:08:13 +0000
Message-ID: <573255.rc4262881076@nixpkgs.nixlore.dev>
In-Reply-To: <573255.patch.baab8e3035f2@nixpkgs.nixlore.dev>
References: <573255@nixpkgs.nixlore.dev> <573255.patch.baab8e3035f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573255#discussion_r4262881076
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opytimark/default.nix b/pkgs/development/python-modules/opytimark/default.nix
> @@ -2,49 +2,41 @@
> [...]
>  
>    pythonImportsCheck = [ "opytimark" ];
>  
>    meta = {
>      description = "Library consisting of optimization benchmarking functions";
>      homepage = "https://github.com/gugarosa/opytimark";
> -    changelog = "https://github.com/gugarosa/opytimark/releases/tag/v${version}";
> +    changelog = "https://github.com/gugarosa/opytimark/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/gugarosa/opytimark/releases/tag/${finalAttrs.src.tag}";
```
