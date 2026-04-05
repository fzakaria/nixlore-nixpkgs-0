From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Sun, 05 Apr 2026 16:58:51 +0000
Message-ID: <501051.rc3037096901@nixpkgs.nixlore.dev>
In-Reply-To: <501051.patch.ca440e49083d@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.patch.ca440e49083d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3037096901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yamtrack/package.nix b/pkgs/by-name/ya/yamtrack/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +    cat > $out/bin/yamtrack <<EOF
> +    #!${runtimeShell}
> +    cd $out/lib/yamtrack
> +    export VERSION=\''${VERSION:-v${finalAttrs.version} (nixpkgs)}
> +    ${python.interpreter} manage.py migrate --noinput
> +    ${python}/bin/celery --app config worker --without-mingle --without-gossip &
> +    ${python}/bin/celery --app config beat &

Those should be run in extra systemd units, not with &.
