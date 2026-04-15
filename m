From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Wed, 15 Apr 2026 17:21:04 +0000
Message-ID: <509346.rc3088199575@nixpkgs.nixlore.dev>
In-Reply-To: <509346.patch.7687ab563435@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.patch.7687ab563435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3088199575
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,306 @@
> [...]
> +      cp -r static/* $out/${python.sitePackages}/bookmarks/static
> +
> +      cp ./manage.py $out/bin/.manage.py
> +      chmod +x $out/bin/.manage.py
> +
> +      makeWrapper $out/bin/.manage.py $out/bin/linkding \
> +        --prefix PYTHONPATH : "${pythonPath}:$out/${python.sitePackages}"
> +      makeWrapper ${lib.getBin python.pkgs.supervisor}/bin/supervisord $out/bin/supervisord \

This wrapper isn't used anywhere and it should probably get removed, so that this doesn't interfere with a standard `supervisord` installation.
