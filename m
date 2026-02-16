From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: fix overlapping mainProgram with kiro package
Date: Mon, 16 Feb 2026 20:09:20 +0000
Message-ID: <491115.rc2813899753@nixpkgs.nixlore.dev>
In-Reply-To: <491115.patch.0905f4e5475c@nixpkgs.nixlore.dev>
References: <491115@nixpkgs.nixlore.dev> <491115.patch.0905f4e5475c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491115#discussion_r2813899753
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro-cli/package.nix b/pkgs/by-name/ki/kiro-cli/package.nix
> @@ -68,16 +68,14 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook preInstall
>    ''
>    + lib.optionalString stdenv.hostPlatform.isLinux ''
> -    install -Dm755 bin/kiro-cli $out/bin/.kiro-wrapped
> +    install -Dm755 bin/kiro-cli $out/bin/kiro-cli

Nit: to prevent repetitions:

```suggestion
    install -Dm755 bin/kiro-cli -t $out/bin
```
