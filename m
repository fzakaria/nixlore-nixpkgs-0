From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sat, 08 Aug 2026 21:56:31 +0000
Message-ID: <550592.rc3741752345@nixpkgs.nixlore.dev>
In-Reply-To: <550592.patch.5af442cd4cb3@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.patch.5af442cd4cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3741752345
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kfilemetadata/default.nix b/pkgs/kde/frameworks/kfilemetadata/default.nix
> @@ -17,13 +19,20 @@ mkKdeDerivation {
> [...]
> -    exiv2
> -    ffmpeg
> -    kconfig
> -    kdegraphics-mobipocket
> -    libappimage
> -  ];
> +  extraBuildInputs =
> +    lib.optionals stdenv.hostPlatform.isLinux [

Just move the order around, it's fine, we can eat a rebuild.
