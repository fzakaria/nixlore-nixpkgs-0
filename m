From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Sun, 29 Mar 2026 19:03:13 +0000
Message-ID: <504779.rc3006631673@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3006631673
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,221 @@
> [...]
> +    mkdir -p $out/lib/headlamp/resources
> +    ln -s ${frontend} $out/lib/headlamp/resources/frontend
> +    ln -s ${server}/bin/headlamp-server $out/lib/headlamp/resources/headlamp-server
> +    mkdir -p $out/lib/headlamp/resources/.plugins
> +    cp ${src}/app/app-build-manifest.json $out/lib/headlamp/resources/
> +
> +    # i18n locales
> +    cp -r ${src}/frontend/src/i18n/locales $out/lib/headlamp/resources/frontend/i18n/locales 2>/dev/null || true

This `cp` targets `$out/lib/headlamp/resources/frontend/...`, but `frontend` is created as a symlink to the immutable Nix store (`ln -s ${frontend} ...` above). The copy will therefore fail (and is currently being silently ignored), so locales will never be installed. Either make `frontend` a real directory under `$out` (copy instead of symlink) or ensure locales are included during the `frontend` build output and drop this copy step.
