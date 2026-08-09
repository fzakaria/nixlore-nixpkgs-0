From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sun, 09 Aug 2026 05:21:53 +0000
Message-ID: <550592.rc3742738846@nixpkgs.nixlore.dev>
In-Reply-To: <550592.patch.5af442cd4cb3@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.patch.5af442cd4cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3742738846
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kfilemetadata/default.nix b/pkgs/kde/frameworks/kfilemetadata/default.nix
> @@ -18,12 +20,16 @@ mkKdeDerivation {
> [...]
>      ffmpeg
>      kconfig
>      kdegraphics-mobipocket
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
>      libappimage
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isFreeBSD) [

These all should probably also be `availableOn` checks?
