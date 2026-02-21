From: "jyn514" <jyn514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flower: init at 0.0.1
Date: Sat, 21 Feb 2026 22:52:49 +0000
Message-ID: <492868.rc2836779767@nixpkgs.nixlore.dev>
In-Reply-To: <492868.patch.4d29ff06b3ff@nixpkgs.nixlore.dev>
References: <492868@nixpkgs.nixlore.dev> <492868.patch.4d29ff06b3ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492868#discussion_r2836779767
X-GitHub-Login: jyn514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flower/package.nix b/pkgs/by-name/fl/flower/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +    chmod -R u+w $HOME/.m2 $HOME/.gitlibs || true
> +
> +    mkdir -p target/ninja
> +    cp -R ${ninjaSrc}/* target/ninja/
> +    chmod -R u+w target/ninja
> +
> +    # Provide a dummy git repository. `native.clj` uses `git describe --always`
> +    # and expects a tracked `defaults` folder to generate `MANIFEST.txt`.

I could have an option to disable this if you want, to use FLOWER_GIT_HASH from the environment or something like that. I’d prefer that to having nix users see a dummy hash.
