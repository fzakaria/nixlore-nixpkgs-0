From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opytimark: 1.0.8 -> 3.0.2, unbreak
Date: Tue, 13 Oct 2026 19:06:50 +0000
Message-ID: <573255.rc4262867760@nixpkgs.nixlore.dev>
In-Reply-To: <573255.patch.baab8e3035f2@nixpkgs.nixlore.dev>
References: <573255@nixpkgs.nixlore.dev> <573255.patch.baab8e3035f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573255#discussion_r4262867760
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opytimark/default.nix b/pkgs/development/python-modules/opytimark/default.nix
> @@ -2,49 +2,41 @@
> [...]
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "gugarosa";
>      repo = "opytimark";
> -    rev = "v${version}";
> -    hash = "sha256-T3OFm10gvGrUXAAHOnO0Zv1nWrXPBXSmEWnbJxrWYU0=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

Use `rev` only if you need to pin to a specific git commit by number.
