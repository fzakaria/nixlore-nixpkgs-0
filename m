From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Wed, 28 Oct 2026 22:21:47 +0000
Message-ID: <442943.rc4406698989@nixpkgs.nixlore.dev>
In-Reply-To: <442943.rc4401612265@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev> <442943.rc4401612265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#discussion_r4406698989
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-pug/default.nix b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-pug/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  - https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm
> +  - https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion
> +*/
> +{
> +  fetchFromGitHub,
> +  nodejs,
> +  pnpm_9,

Hmm, rebuild didn't take kindly to that;

> `/nix/store/rbljmkclprah99s0p3c59h318pb08rjj-prettier-plugin-pug-3.4.2`
> ...
> `       >  ERR_PNPM_NO_OFFLINE_TARBALL  A package is missing from the store but cannot download it in offline mode. The missing package may be downloaded from https://registry.npmjs.org/pug-lexer/-/pug-lexer-5.0.1.tgz.`

... for the next force push I'll be moving version specific stuff into the `passthru.plugins` of `pkgs/by-name/pr/prettier/package.nix` so potential for surprises are consolidated x-]
