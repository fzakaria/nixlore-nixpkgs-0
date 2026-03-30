From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Mon, 30 Mar 2026 22:16:07 +0000
Message-ID: <504873.rc3012463398@nixpkgs.nixlore.dev>
In-Reply-To: <504873.patch.8a642ae706d0@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.patch.8a642ae706d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3012463398
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai-jail/package.nix b/pkgs/by-name/ja/jai-jail/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  CC = "${buildPackages.gcc15}/bin/gcc";
> +  CXX = "${buildPackages.gcc15}/bin/g++";
> +
> +  preConfigure = ''
> +    ./autogen.sh
> +  '';

Could use [`autoreconfHook`](https://nixos.org/manual/nixpkgs/stable/#setup-hook-autoconf) in `nativeBuildInputs` instead.
