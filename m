From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-knots: 29.3.knots20260210 -> 29.3.knots20260508
Date: Sun, 17 May 2026 11:28:22 +0000
Message-ID: <519753.rc3254541216@nixpkgs.nixlore.dev>
In-Reply-To: <519753.patch.267a26726793@nixpkgs.nixlore.dev>
References: <519753@nixpkgs.nixlore.dev> <519753.patch.267a26726793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519753#discussion_r3254541216
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin-knots/default.nix b/pkgs/applications/blockchains/bitcoin-knots/default.nix
> @@ -151,6 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # building with db48 (for legacy wallet support) is broken on Darwin
>      (lib.cmakeBool "WITH_BDB" (withWallet && !stdenv.hostPlatform.isDarwin))
>      (lib.cmakeBool "WITH_USDT" enableTracing)
> +    "-D RDTS_CONSENT=RUNTIME_WARN"

```suggestion
    (lib.cmakeFeature "RDTS_CONSENT" "RUNTIME_WARN")
```
