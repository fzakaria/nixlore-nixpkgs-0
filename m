From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Sat, 29 Aug 2026 21:04:57 +0000
Message-ID: <550046.rc3887677898@nixpkgs.nixlore.dev>
In-Reply-To: <550046.rc3885694263@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.rc3885694263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3887677898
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

i found this approach in gitlab to make state directory configurable without having to recompile the package on configuration changes
```
pkgs/by-name/gi/gitlab/package.nix
414:    ln -sf /run/gitlab/log $out/share/gitlab/log
415:    ln -sf /run/gitlab/uploads $out/share/gitlab/public/uploads
416:    ln -sf /run/gitlab/config $out/share/gitlab/config
417:    ln -sf /run/gitlab/tmp $out/share/gitlab/tmp
```
in this case i dropped configurable state dir so it's fine to hardcode this. but how would you solve cases like configurable state dirs (in case you can't change it in the app config but i'll have a look in greenlight for this)?
