From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Sat, 29 Aug 2026 21:35:21 +0000
Message-ID: <550046.rc3887740525@nixpkgs.nixlore.dev>
In-Reply-To: <550046.rc3885694263@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.rc3885694263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3887740525
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp -r app bin config config.ru db lib public vendor Gemfile Gemfile.lock Rakefile $out/
> +    ln -sf /run/greenlight/tmp $out/tmp
> +    ln -sf /run/greenlight/log $out/log
> +    ln -sf /run/greenlight/storage $out/storage

your advice to patch storage and log paths worked :) for tmp i jsut symlink to /tmp and in systemd we'll have PrivateTmp = true
