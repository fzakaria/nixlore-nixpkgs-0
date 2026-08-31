From: "prauscher" <prauscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmbusmeters: init at 3.0.0
Date: Mon, 31 Aug 2026 19:22:10 +0000
Message-ID: <470414.rc3897630006@nixpkgs.nixlore.dev>
In-Reply-To: <470414.rc3897403123@nixpkgs.nixlore.dev>
References: <470414@nixpkgs.nixlore.dev> <470414.rc3897403123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470414#discussion_r3897630006
X-GitHub-Login: prauscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wm/wmbusmeters/package.nix b/pkgs/by-name/wm/wmbusmeters/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  postPatch = ''
> +    patchShebangs scripts/generate_authors.sh
> +    patchShebangs scripts/generate_short_manual.sh
> +    patchShebangs test.sh tests/*.sh
> +  '';
> +
> +  # avoid install.sh

Because install.sh is quite hardcoded for `${ROOT}/usr/bin`, by default adds a user and performs other actions which are already covered by `makeDerivation`
