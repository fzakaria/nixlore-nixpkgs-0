From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Fri, 01 May 2026 19:12:58 +0000
Message-ID: <504779.rc3174764423@nixpkgs.nixlore.dev>
In-Reply-To: <504779.rc3174564311@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.rc3174564311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3174764423
X-GitHub-Login: dylanmtaylor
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

I looked into this but I don't think patching package.json would help here as the `../frontend` reference in package.json is only used by build-time scripts, not at runtime. At runtime, the compiled main.js resolves everything through process.resourcesPath. It's also used as a boolean check (!process.resourcesPath) to detect whether the app is running inside Electron.

I think the wrapper approach is the cleanest option here.
