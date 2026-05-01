From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Fri, 01 May 2026 20:43:59 +0000
Message-ID: <504779.rc3175141723@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3175141723
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    const path = require('path');
> +    const { app } = require('electron');
> +    const resourcesPath = path.resolve(__dirname, '..', 'resources');
> +    Object.defineProperty(process, 'resourcesPath', {
> +      get: () => resourcesPath,
> +      configurable: false,
> +    });
> +    app.setVersion('${headlamp-server.version}');

`app.setVersion(...)` is not part of Electron's `app` API (Electron derives the version from `app.getVersion()` / `package.json`). Calling this will throw at runtime and prevent the app from starting. Consider removing this call and, if you need a custom version string, inject it into `package.json`'s `version` field (or read it from an env/file) instead.
