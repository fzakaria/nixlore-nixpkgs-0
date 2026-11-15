From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] converged-security-suite: reduce checkPhase log spam
Date: Sun, 15 Nov 2026 10:51:57 +0000
Message-ID: <588522.rc4578066516@nixpkgs.nixlore.dev>
In-Reply-To: <588522.patch.f5ed4054163a@nixpkgs.nixlore.dev>
References: <588522@nixpkgs.nixlore.dev> <588522.patch.f5ed4054163a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588522#discussion_r4578066516
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/converged-security-suite/package.nix b/pkgs/by-name/co/converged-security-suite/package.nix
> @@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
>    ];
>  
>    checkPhase = ''
> -    go test -v ./pkg/...
> +    go test ./pkg/...
>    '';

I would just use `checkFlags` instead of a custom `checkPhase`

```
    checkFlags = [
      "./pkg/..."
    ];
```
