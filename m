From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snell: add updateScript
Date: Mon, 12 Jan 2026 15:58:26 +0000
Message-ID: <479289.rc2682893882@nixpkgs.nixlore.dev>
In-Reply-To: <479289.rc2682753705@nixpkgs.nixlore.dev>
References: <479289@nixpkgs.nixlore.dev> <479289.rc2682753705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479289#discussion_r2682893882
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snell/package.nix b/pkgs/by-name/sn/snell/package.nix
> @@ -1,54 +1,64 @@
> [...]
>      homepage = "https://kb.nssurge.com/surge-knowledge-base/release-notes/snell";
>      license = lib.licenses.unfree;
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> -    platforms = lib.attrNames platformMap;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

The version is currently generated into sources.nix by update.sh.
I think it would be simpler to specify the platform directly
