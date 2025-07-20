From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espanso-wayland: fix eval on darwin
Date: Sun, 20 Jul 2025 17:15:50 +0000
Message-ID: <426955.rc2217891848@nixpkgs.nixlore.dev>
In-Reply-To: <426955.rc2217854518@nixpkgs.nixlore.dev>
References: <426955@nixpkgs.nixlore.dev> <426955.rc2217854518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426955#discussion_r2217891848
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2128,8 +2128,7 @@ with pkgs;
>  
>    espanso-wayland = espanso.override {
>      x11Support = false;
> -    waylandSupport = true;
> -    espanso = espanso-wayland;
> +    waylandSupport = !stdenv.hostPlatform.isDarwin;

Ah, I see. Hadn't thought that through, thanks.

Seems fine in that case.

I should should copy over the nixosTest I PRed to espanso/espanso. Those would run automatically when the module is changed, right?
