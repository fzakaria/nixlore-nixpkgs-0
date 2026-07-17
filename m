From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 10.0.0 -> 10.0.2
Date: Fri, 17 Jul 2026 14:35:13 +0000
Message-ID: <528118.rc3603943684@nixpkgs.nixlore.dev>
In-Reply-To: <528118.rc3544925532@nixpkgs.nixlore.dev>
References: <528118@nixpkgs.nixlore.dev> <528118.rc3544925532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528118#discussion_r3603943684
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
> @@ -20,25 +20,26 @@
> [...]
>    check,
>    bash,
> -  gawk,
>    inotify-tools,
>    buildPackages,
>    nix-update-script,
>    nixosTests,
> +  enableLibseat ? false,

Enabling libseat during compilation does not prevent it from being disabled in the configuration.
I have removed the code that causes local builds.
I changed the default option, first to avoid the numerous issues caused by libseat, and second to align with the new upstream default settings.
