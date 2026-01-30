From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convertx: init at 0.17.0
Date: Fri, 30 Jan 2026 15:52:48 +0000
Message-ID: <483429.rc2746899884@nixpkgs.nixlore.dev>
In-Reply-To: <483429.patch.9d6f8f204dc1@nixpkgs.nixlore.dev>
References: <483429@nixpkgs.nixlore.dev> <483429.patch.9d6f8f204dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483429#discussion_r2746899884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/convertx/package.nix b/pkgs/by-name/co/convertx/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  dontConfigure = true;
> +
> +  buildPhase = ''
> +    ln -s ${node_modules}/lib/node_modules ./node_modules
> +    ${tailwindcss_4}/bin/tailwindcss -i ./src/main.css -o ./public/generated.css
> +    ${typescript}/bin/tsc

```suggestion
    tailwindcss -i ./src/main.css -o ./public/generated.css
    tsc
```
Please put those into nativeBuildInputs

Also we should run preBuild and postBuild hooks here
