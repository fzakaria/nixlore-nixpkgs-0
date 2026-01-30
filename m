From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonfly-reverb: cleanup; add build options; disable vst2; add mrtnvgr to maintainers
Date: Fri, 30 Jan 2026 00:41:00 +0000
Message-ID: <471715.rc2744126300@nixpkgs.nixlore.dev>
In-Reply-To: <471715.rc2739662902@nixpkgs.nixlore.dev>
References: <471715@nixpkgs.nixlore.dev> <471715.rc2739662902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471715#discussion_r2744126300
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

I'm not asking you to "prove it works", I'm just not merging things that I cannot know if they work or not. I don't have ARM hardware to test myself, so I rely on you telling me if you've ran the binary and it didn't explode immediately. Please understand that one of my responsibilities is to ensure that nixpkgs is always working correctly, which means I cannot in good conscience add a package that might be completely broken, and simply wait for an end user to be affected by my mistake.
