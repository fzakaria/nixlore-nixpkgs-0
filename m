From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gate12: add build options, add mrtnvgr to maintainers
Date: Mon, 10 Nov 2025 07:23:55 +0000
Message-ID: <460260.rc2509057676@nixpkgs.nixlore.dev>
In-Reply-To: <460260.patch.a6aeea504d55@nixpkgs.nixlore.dev>
References: <460260@nixpkgs.nixlore.dev> <460260.patch.a6aeea504d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460260#discussion_r2509057676
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gate12/package.nix b/pkgs/by-name/ga/gate12/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    "-DCMAKE_RANLIB=${lib.getExe' stdenv.cc.cc "gcc-ranlib"}"
> +    (lib.cmakeBool "BUILD_STANDALONE" buildStandalone)
> +  ];
> +
> +  preBuild = ''
> +    # Fontconfig error: No writable cache directories
> +    export XDG_CACHE_HOME=$(mktemp -d)
> +  '';

add `writableTmpDirAsHomeHook` to `nativeBuildInputs` instead
