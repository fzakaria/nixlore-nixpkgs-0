From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: 0.1.4 -> 0.2.1
Date: Sun, 12 Jul 2026 21:22:42 +0000
Message-ID: <539100.rc3567149366@nixpkgs.nixlore.dev>
In-Reply-To: <539100.patch.9518dc43b437@nixpkgs.nixlore.dev>
References: <539100@nixpkgs.nixlore.dev> <539100.patch.9518dc43b437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539100#discussion_r3567149366
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
> @@ -53,7 +54,105 @@ stdenv.mkDerivation (finalAttrs: {
>      "RELEASE=1"
>    ];
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = lib.getExe (writeShellApplication {

First of all, this is hard to read and maintain. But also, I don't think it's a job for an update script to guard against newer versions that may need an adjustment in the package definition. Let it bump and let the one who ran the update script confirm that it builds.
