From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-talk-desktop: fix pipewire audio issue
Date: Sat, 14 Mar 2026 09:35:17 +0000
Message-ID: <499506.rc2935036724@nixpkgs.nixlore.dev>
In-Reply-To: <499506.rc2934581181@nixpkgs.nixlore.dev>
References: <499506@nixpkgs.nixlore.dev> <499506.rc2934581181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499506#discussion_r2935036724
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
> @@ -102,11 +103,15 @@ let
> [...]
>  
>      # Required to launch the application and proceed past the zygote_linux fork() process
>      # Fixes `Zygote could not fork`
> -    runtimeDependencies = [ systemd ];
> +    runtimeDependencies = [
> +      systemd
> +      libpulseaudio
> +    ];

Thank you. I moved the comment 👍
