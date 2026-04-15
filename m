From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Wed, 15 Apr 2026 17:33:24 +0000
Message-ID: <509346.rc3088263133@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3088204840@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3088204840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3088263133
X-GitHub-Login: squat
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

No, because we're not using the uwsgi service here. That's also why there's no risk of interfering with people's uwsgi installations here. We are wrapping the uwsgi binary and execing it in our own systemd service
