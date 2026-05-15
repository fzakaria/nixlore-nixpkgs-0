From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ringing-lib: 0-unstable-2025-07-16 -> 0-unstable-2026-05-12
Date: Fri, 15 May 2026 21:47:30 +0000
Message-ID: <479650.rc3251169442@nixpkgs.nixlore.dev>
In-Reply-To: <479650.patch.f7a288307c0f@nixpkgs.nixlore.dev>
References: <479650@nixpkgs.nixlore.dev> <479650.patch.f7a288307c0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479650#discussion_r3251169442
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringing-lib/package.nix b/pkgs/by-name/ri/ringing-lib/package.nix
> @@ -11,26 +10,33 @@
> [...]
>      xercesc
>    ];
>  
> +  installPhase = ''
> +    runHook preInstall
> +    make install PREFIX=''$out
> +    runHook postInstall
> +  '';

```suggestion
  makeFlags = [
    "PREFIX=${placeholder "out"}"
  ];
```
