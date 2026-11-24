From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opytimark: 1.0.8 -> 3.0.2, unbreak
Date: Tue, 24 Nov 2026 22:30:25 +0000
Message-ID: <573255.rc4687422289@nixpkgs.nixlore.dev>
In-Reply-To: <573255.patch.baab8e3035f2@nixpkgs.nixlore.dev>
References: <573255@nixpkgs.nixlore.dev> <573255.patch.baab8e3035f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573255#discussion_r4687422289
X-GitHub-Login: thunze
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
> +    changelog = "https://github.com/gugarosa/opytimark/releases/tag/v${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/gugarosa/opytimark/releases/tag/${finalAttrs.src.tag}";
```

I'm going to push this fix to avoid further delay in landing the update.
