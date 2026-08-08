From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sat, 08 Aug 2026 21:58:38 +0000
Message-ID: <550592.rc3741755708@nixpkgs.nixlore.dev>
In-Reply-To: <550592.patch.d151ae5788b4@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.patch.d151ae5788b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3741755708
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kio-extras/default.nix b/pkgs/kde/gear/kio-extras/default.nix
> @@ -33,15 +35,28 @@ mkKdeDerivation {
> [...]
>  
> -  postInstall = ''
> +  excludeDependencies = lib.optionals stdenv.hostPlatform.isDarwin [
> +    "plasma-activities"
> +    "plasma-activities-stats"
> +  ];
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''

Is the file just not installed on Darwin? Then probably just --replace-warn
