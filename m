From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corepack: 0.34.6 -> 0.34.7
Date: Wed, 22 Apr 2026 17:45:25 +0000
Message-ID: <512286.rc3125867412@nixpkgs.nixlore.dev>
In-Reply-To: <512286.patch.33de201e19d2@nixpkgs.nixlore.dev>
References: <512286@nixpkgs.nixlore.dev> <512286.patch.33de201e19d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512286#discussion_r3125867412
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -98,10 +98,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -  '';
> +  # vitest fails to start in the Darwin sandbox with `ENOTFOUND localhost`, so skip there.
> +  preInstallCheck =
> +    lib.optional (stdenvNoCC.hostPlatform.isLinux && lib.versionAtLeast nodejs.version "22")
> +      ''
> +        # Exclude test files that require internet access.
> +        NOCK_ENV=replay yarn test --reporter tap --exclude tests/config.test.ts --exclude tests/Use.test.ts
> +      '';

Can you instead try to pull https://github.com/nodejs/corepack/pull/816?
