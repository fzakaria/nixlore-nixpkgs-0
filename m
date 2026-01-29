From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonfly-reverb: cleanup; add build options; disable vst2; add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 14:48:41 +0000
Message-ID: <471715.rc2742035814@nixpkgs.nixlore.dev>
In-Reply-To: <471715.rc2739662902@nixpkgs.nixlore.dev>
References: <471715@nixpkgs.nixlore.dev> <471715.rc2739662902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471715#discussion_r2742035814
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragonfly-reverb/package.nix b/pkgs/by-name/dr/dragonfly-reverb/package.nix
> @@ -33,27 +52,50 @@ stdenv.mkDerivation rec {
> [...]
> -    maintainers = [ lib.maintainers.magnetophon ];
> +    maintainers = with lib.maintainers; [
> +      magnetophon
> +      mrtnvgr
> +    ];
>      license = lib.licenses.gpl3Plus;
> -    platforms = [ "x86_64-linux" ];
> +    platforms = lib.platforms.linux;

@SigmaSquadron As you can see below, it does build on aarch64-linux.
TBH: none of the software I packaged has been tested by my on anything but x86-64-linux.
No-one ever asked to prove it works on other platforms: if it works on my platform and it builds on the others, we merge and assume it works on each platform until someone opens an issue saying otherwise.
