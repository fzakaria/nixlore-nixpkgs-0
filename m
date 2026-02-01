From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: 2.7.0 -> 2.7.1
Date: Sun, 01 Feb 2026 05:41:20 +0000
Message-ID: <485849.rc2750578808@nixpkgs.nixlore.dev>
In-Reply-To: <485849.patch.0f2dbdd32823@nixpkgs.nixlore.dev>
References: <485849@nixpkgs.nixlore.dev> <485849.patch.0f2dbdd32823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485849#discussion_r2750578808
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yubihsm-shell/package.nix b/pkgs/by-name/yu/yubihsm-shell/package.nix
> @@ -2,52 +2,43 @@
> [...]
> -    (fetchpatch {
> -      url = "https://github.com/Yubico/yubihsm-shell/pull/493.patch";
> -      hash = "sha256-mM4ef1GV7BJT+EZ8B7+ejleTocglhxCWO/RKHZN69GE=";
> -    })
> -  ];
> -
>    postPatch = ''
> -    # Can't find libyubihsm at runtime because of dlopen() in C code

Replaced with ~~a wrapper and (DY)LD_LIBRARY_PATH~~ rpath tweaks using patchelf
