From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Wed, 15 Apr 2026 17:22:05 +0000
Message-ID: <509346.rc3088204840@nixpkgs.nixlore.dev>
In-Reply-To: <509346.patch.7687ab563435@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.patch.7687ab563435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3088204840
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,306 @@
> [...]
> +      cp ./manage.py $out/bin/.manage.py
> +      chmod +x $out/bin/.manage.py
> +
> +      makeWrapper $out/bin/.manage.py $out/bin/linkding \
> +        --prefix PYTHONPATH : "${pythonPath}:$out/${python.sitePackages}"
> +      makeWrapper ${lib.getBin python.pkgs.supervisor}/bin/supervisord $out/bin/supervisord \
> +        --prefix PYTHONPATH : "${pythonPath}:$out/${python.sitePackages}"
> +      makeWrapper ${lib.getExe uwsgiWithPython} $out/bin/uwsgi \

Could this be replaced with just adding `PYTHON_PATH` to the `environment` of the uwsgi service? Same reasoning as for the `supervisord` wrapper, we don't want to interfere with folks' uwsgi installations.
