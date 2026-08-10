From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier-plugin-tailwindcss: init at 0.8.1
Date: Mon, 10 Aug 2026 17:32:34 +0000
Message-ID: <544562.rc3751861046@nixpkgs.nixlore.dev>
In-Reply-To: <544562.patch.7535dbcd10ea@nixpkgs.nixlore.dev>
References: <544562@nixpkgs.nixlore.dev> <544562.patch.7535dbcd10ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544562#discussion_r3751861046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix b/pkgs/by-name/pr/prettier-plugin-tailwindcss/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/node_modules/prettier-plugin-tailwindcss
> +    cp -r package.json dist $out/lib/node_modules/prettier-plugin-tailwindcss/
> +
> +    # Workaround for "Cannot find package 'prettier' imported from ..."
> +    mkdir -p $out/lib/node_modules/prettier-plugin-tailwindcss/node_modules
> +    cp -rL node_modules/prettier $out/lib/node_modules/prettier-plugin-tailwindcss/node_modules/

Can we use pnpm deploy or similar instead?
