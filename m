From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-talk-desktop: fix pipewire audio issue
Date: Sat, 14 Mar 2026 03:20:54 +0000
Message-ID: <499506.rc2934581181@nixpkgs.nixlore.dev>
In-Reply-To: <499506.patch.5b90ef46d34f@nixpkgs.nixlore.dev>
References: <499506@nixpkgs.nixlore.dev> <499506.patch.5b90ef46d34f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499506#discussion_r2934581181
X-GitHub-Login: kashw2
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

Can we also update the comment above `runtimeDependencies` to specify that it's only relevant to the systemd runtime dependency? Just so people don't think systemd and libpulseaudio are a package deal to overcome that issue
