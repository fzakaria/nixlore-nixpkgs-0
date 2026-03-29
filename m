From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kermit: fix build
Date: Sun, 29 Mar 2026 18:27:48 +0000
Message-ID: <504607.rc3006586991@nixpkgs.nixlore.dev>
In-Reply-To: <504607.patch.ac6b7b322f2d@nixpkgs.nixlore.dev>
References: <504607@nixpkgs.nixlore.dev> <504607.patch.ac6b7b322f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504607#discussion_r3006586991
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kermit/package.nix b/pkgs/by-name/ke/kermit/package.nix
> @@ -1,51 +1,63 @@
> [...]
>    ];
>  
>    unpackPhase = ''
> -    mkdir -p src
> -    pushd src
> +    runHook preUnpack
>      tar xvzf $src
> +    runHook postUnpack

Is this phase really required ?
