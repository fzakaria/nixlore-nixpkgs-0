From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blackmagic-desktop-video,linuxPackages.decklink: 16.3 -> 16.6, unbreak
Date: Thu, 03 Dec 2026 01:34:45 +0000
Message-ID: <581261.rc4778660669@nixpkgs.nixlore.dev>
In-Reply-To: <581261.rc4777037255@nixpkgs.nixlore.dev>
References: <581261@nixpkgs.nixlore.dev> <581261.rc4777037255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581261#discussion_r4778660669
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
> @@ -16,8 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    version = "16.3";
>  
> +  nativeBuildInputs = [
> +    patchelf
> +  ];
> +
>    buildInputs = [
> -    autoPatchelfHook

Ahhh, you're right! I could have swore I tried this because I realized that's where it's supposed to actually be but maybe I had some other stuff preventing it from working. I'll have some fixes and another nixpkgs-review coming in shortly.
