From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonfly-reverb: cleanup; add build options; disable vst2; add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 05:32:10 +0000
Message-ID: <471715.rc2740031607@nixpkgs.nixlore.dev>
In-Reply-To: <471715.rc2739662902@nixpkgs.nixlore.dev>
References: <471715@nixpkgs.nixlore.dev> <471715.rc2739662902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471715#discussion_r2740031607
X-GitHub-Login: SigmaSquadron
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

Then we either need to make sure it works on aarch64-linux or use `lib.system.inspect` to define just x86_64-linux.
