From: "quinnputer" <quinnputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] safe-chain: init at 1.5.25
Date: Wed, 14 Oct 2026 09:04:57 +0000
Message-ID: <573150.rc4268807867@nixpkgs.nixlore.dev>
In-Reply-To: <573150.rc4266465631@nixpkgs.nixlore.dev>
References: <573150@nixpkgs.nixlore.dev> <573150.rc4266465631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573150#discussion_r4268807867
X-GitHub-Login: quinnputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/safe-chain/package.nix b/pkgs/by-name/sa/safe-chain/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    substituteInPlace "packages/safe-chain/package.json" --replace "\"version\": \"1.0.0\"" "\"version\": \"${finalAttrs.version}\""
> +  '';
> +
> +  installPhase = ''
> +    npmWorkspace=packages/safe-chain runHook npmInstallHook
> +    cp -r "packages" "$out/lib/node_modules/aikido-safe-chain-workspace"
> +    rm -rf "$out/lib/node_modules/aikido-safe-chain-workspace/node_modules/@aikidosec/safe-chain-e2e-tests"
> +  '';

I initially wrote this package quite a while ago, so I don't quite remember why I did it this way tbh. I think I came up with a cleaner way to do this now though.
