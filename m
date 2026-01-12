From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snell: add updateScript
Date: Mon, 12 Jan 2026 15:52:27 +0000
Message-ID: <479289.rc2682870945@nixpkgs.nixlore.dev>
In-Reply-To: <479289.rc2682752981@nixpkgs.nixlore.dev>
References: <479289@nixpkgs.nixlore.dev> <479289.rc2682752981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479289#discussion_r2682870945
X-GitHub-Login: mlyxshi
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

The upstream binary is compressed with upx.

On normal Linux system, it runs successfully because /lib64/ld-linux-x86-64.so.2 is present.

On NixOS, this path does not exist by default, so the binary should be unpacked with UPX and patched using autoPatchelfHook to fix the ELF interpreter path.
