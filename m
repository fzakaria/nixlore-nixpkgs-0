From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Sat, 29 Aug 2026 13:07:18 +0000
Message-ID: <550046.rc3886655967@nixpkgs.nixlore.dev>
In-Reply-To: <550046.rc3885694263@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.rc3885694263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3886655967
X-GitHub-Login: sempiternal-aurora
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

Even better, it seems that some of these are defined by `config/secrets.yml` or `config/storage.yml`. Would we be able to modify these files (maybe in postPatch or something) so that we don't need to symlink these files at all?
