From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snell: add updateScript
Date: Mon, 12 Jan 2026 15:23:55 +0000
Message-ID: <479289.rc2682752981@nixpkgs.nixlore.dev>
In-Reply-To: <479289.patch.548e5bd535ab@nixpkgs.nixlore.dev>
References: <479289@nixpkgs.nixlore.dev> <479289.patch.548e5bd535ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479289#discussion_r2682752981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snell/package.nix b/pkgs/by-name/sn/snell/package.nix
> @@ -1,54 +1,64 @@
> [...]
>      (lib.getLib stdenv.cc.cc)
>    ];
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +
> +    unzip $src
> +    upx -d snell-server

I don't think we should run upx here. It increases load times and so big can the binary not be, right?
