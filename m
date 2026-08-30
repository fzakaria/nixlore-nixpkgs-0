From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Sun, 30 Aug 2026 09:21:48 +0000
Message-ID: <550046.rc3888978951@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.f0833b4942c1@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.f0833b4942c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3888978951
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp -r app bin config config.ru db lib public vendor Gemfile Gemfile.lock Rakefile $out/

Should we draw the Gemfile.lock from the one we vendor in nixpkgs? Just so it reflects the Gemfile we used to install/source the dependencies

Also, can all these files be placed under `$out/share/greenlight`, and then have the `$out/bin` link to `$out/share/greenlight/bin`, similar for lib? Just cleans up the derivation and makes it closer to a FHS env
