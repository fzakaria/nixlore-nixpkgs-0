From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Fri, 01 May 2026 18:16:27 +0000
Message-ID: <504779.rc3174529128@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3174529128
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +
> +    installPhase = ''
> +      runHook preInstall
> +
> +      mkdir -p $out/lib/headlamp/app/build $out/lib/headlamp/app/node_modules
> +
> +      cp package.json $out/lib/headlamp/app/
> +      cp build/main.js build/preload.js $out/lib/headlamp/app/build/

We can let `install` take care of creating directories. Additionally, if needed we can specify the modes using `-mXXX`

```suggestion
      install -Dt $out/lib/headlamp/app package.json
      install -Dt $out/lib/headlamp/app/build build/main.js build/preload.js
```
