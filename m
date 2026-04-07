From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Tue, 07 Apr 2026 22:33:43 +0000
Message-ID: <501051.rc3048222275@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc3037096901@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc3037096901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3048222275
X-GitHub-Login: dav-wolff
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

As I wrote in the PR description my intention was that you can easily run yamtrack outside the nixos service and for that purpose I wanted this script to reflect yamtrack's entrypoint.sh.
If you think that's bad, I'm thinking to instead expose these as `yamtrack-migrate`, `yamtrack`, `yamtrack-celery-worker` and `yamtrack-celery-beat` in the bin directory.
