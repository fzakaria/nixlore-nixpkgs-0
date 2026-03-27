From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unblob: 25.5.26 -> 26.3.30
Date: Fri, 27 Mar 2026 22:20:07 +0000
Message-ID: <504017.rc3003495905@nixpkgs.nixlore.dev>
In-Reply-To: <504017.patch.f260d101a4ce@nixpkgs.nixlore.dev>
References: <504017@nixpkgs.nixlore.dev> <504017.patch.f260d101a4ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504017#discussion_r3003495905
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -47,26 +47,28 @@ let
> [...]
>    };
>  
> +  patches = [ ./turn-off-pytest-cov.patch ];
> +
>    strictDeps = true;
>  
> -  build-system = with python3.pkgs; [ poetry-core ];
> +  build-system = [ rustPlatform.maturinBuildHook ];

```suggestion
  nativeBuildInputs = [ rustPlatform.maturinBuildHook ];
```
