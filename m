From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-ide: fix agent startup on Linux
Date: Wed, 25 Nov 2026 13:14:40 +0000
Message-ID: <589441.rc4695418688@nixpkgs.nixlore.dev>
In-Reply-To: <589441.rc4647851454@nixpkgs.nixlore.dev>
References: <589441@nixpkgs.nixlore.dev> <589441.rc4647851454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589441#discussion_r4695418688
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-ide/package.nix b/pkgs/by-name/an/antigravity-ide/package.nix
> @@ -27,9 +30,29 @@ buildVscode {
>    libraryName = "antigravity-ide";
>    iconName = "antigravity-ide";
>  
> -  src = fetchurl { inherit (source) url sha256; };
> +  src =
> +    if hostPlatform.isLinux then
> +      applyPatches {

These replacement strings are fragile across updates.

Upstream already handles both behaviors together. On Google cloud workstations, the extension recognizes `/usr/bin/agy` as preinstalled and skips acquisition. I’d follow #586775: point that preinstalled path at `${lib.getExe antigravity-cli}`. That lets upstream launch the CLI normally and Nix update it.

2.9.0 also has a periodic updater that bypasses startup acquisition; `ANTIGRAVITY_PERIODIC_UPDATE_CHECK_INTERVAL_MS=0` disables that timer.

Separately, I’d apply the edit in the IDE’s own `postPatch`.
