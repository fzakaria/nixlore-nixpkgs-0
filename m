From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Fri, 01 May 2026 18:21:12 +0000
Message-ID: <504779.rc3174547097@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3174547097
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +    # Wrapper
> +    mkdir -p $out/bin
> +    makeWrapper ${electron}/bin/electron $out/bin/headlamp \
> +      --add-flags $out/lib/headlamp/app \
> +      --prefix PATH : ${headlamp-server}/bin
> +
> +    # Also expose the server standalone
> +    ln -s ${headlamp-server}/bin/headlamp-server $out/bin/headlamp-server

I think this wouldn't be needed (anymore) as there is a standalone server package now. Especially as this doesn't do the plumbing to hook the UI up.
