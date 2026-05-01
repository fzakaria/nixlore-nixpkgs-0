From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Fri, 01 May 2026 18:25:20 +0000
Message-ID: <504779.rc3174564311@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3174564311
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +    Object.defineProperty(process, 'resourcesPath', {
> +      get: () => resourcesPath,
> +      configurable: false,
> +    });
> +    app.setVersion('${headlamp-server.version}');
> +    app.setName('Headlamp');
> +    require('./build/main.js');
> +    ENTRY

I think we might be able to hook this up in the electron build itself by patching `app/package.json` and replacing `../frontend` with `${headlamp-frontend}`
