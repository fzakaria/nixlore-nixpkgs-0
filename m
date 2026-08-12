From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Wed, 12 Aug 2026 12:05:19 +0000
Message-ID: <550046.rc3766221196@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.f0833b4942c1@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.f0833b4942c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3766221196
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    export BUNDLE_WITHOUT=development:test
> +    export RAILS_ENV=production
> +    export DATABASE_URL=nulldb://db
> +    export SECRET_KEY_BASE=1
> +    bundle exec rails assets:precompile
> +  '';
> +
> +  installPhase = ''

doesn't it need runHook {pre,post}Install around?
