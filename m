From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlkit: also install barry
Date: Fri, 26 Jun 2026 16:26:54 +0000
Message-ID: <528275.rc3482746957@nixpkgs.nixlore.dev>
In-Reply-To: <528275.rc3482570153@nixpkgs.nixlore.dev>
References: <528275@nixpkgs.nixlore.dev> <528275.rc3482570153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528275#discussion_r3482746957
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlkit/package.nix b/pkgs/by-name/ml/mlkit/package.nix
> @@ -54,7 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      license = lib.licenses.gpl2Plus;
> -    platforms = lib.platforms.unix;
> +    platforms = [
> +      "aarch64-darwin"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "x86_64-linux"
> +    ];

Interesting, I wasn’t fully aware of the limitation. I’m pretty sure MLKit works on Darwin though; checking in with a friend on that.

edit: I think that was always through x86 emulation. I think leaving x86_64-darwin in the list is fine even if Nixpkgs doesn’t build it.
