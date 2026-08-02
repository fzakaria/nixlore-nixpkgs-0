From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Sun, 02 Aug 2026 23:08:31 +0000
Message-ID: <548530.rc3700546302@nixpkgs.nixlore.dev>
In-Reply-To: <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3700546302
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dispatcharr/package.nix b/pkgs/by-name/di/dispatcharr/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +        version: "2.1.5",
> +        resolved: "https://registry.npmjs.org/webworkify-webpack/-/webworkify-webpack-2.1.5.tgz",
> +        integrity: "sha512-2akF8FIyUvbiBBdD+RoHpoTbHMQF2HwjcxfDvgztAX5YwbZNyrtfUMgvfgFVsgDhDPVTlkbb5vyasqDHfIDPQw==",
> +        license: "MIT"
> +      }
> +      | .packages["node_modules/mpegts.js"].dependencies["webworkify-webpack"] = "2.1.5"
> +    ' frontend/package-lock.json > frontend/package-lock.json.tmp
> +    mv frontend/package-lock.json.tmp frontend/package-lock.json

```suggestion
    ' frontend/package-lock.json | sponge frontend/package-lock.json
```

Use `sponge` instead
