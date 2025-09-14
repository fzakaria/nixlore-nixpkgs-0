From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi: move to by-name, cleanup
Date: Sun, 14 Sep 2025 07:50:49 +0000
Message-ID: <442832.rc2347175443@nixpkgs.nixlore.dev>
In-Reply-To: <442832.patch.d0453647d4f2@nixpkgs.nixlore.dev>
References: <442832@nixpkgs.nixlore.dev> <442832.patch.d0453647d4f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442832#discussion_r2347175443
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-unwrapped/package.nix b/pkgs/by-name/ro/rofi-unwrapped/package.nix
> @@ -91,22 +94,29 @@ stdenv.mkDerivation rec {
> [...]
> +    changelog = "https://github.com/davatorium/rofi/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
>        bew
>        SchweGELBin
>      ];
> -    platforms = with platforms; linux;
> +    platforms = with lib.platforms; linux;

Since we have only one, why not do this?
```suggestion
    platforms = lib.platforms.linux;
```
