From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Wed, 15 Apr 2026 17:34:09 +0000
Message-ID: <509346.rc3088267324@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3088199575@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3088199575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3088267324
X-GitHub-Login: squat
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

Ah thanks, this is leftover from an early packaging attempt
