From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prettier-plugin-jinja-template: Cannot find module 'prettier/doc'
Date: Wed, 28 Oct 2026 22:59:50 +0000
Message-ID: <545304.c6482897232@nixpkgs.nixlore.dev>
In-Reply-To: <545304@nixpkgs.nixlore.dev>
References: <545304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545304#issuecomment-6482897232
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After looking into it, I discovered that prettier-plugin-jinja-template does not list prettier as a full dependency, only as a peer dependency.

[`prettier/plugin-php` → `v0.24.0` `package.json`](https://github.com/prettier/plugin-php/blob/v0.24.0/package.json#L58-L60) also lists `prettier` within the `peerDependencies` so I doubt that's the source of issues

I've a hunch that `yarnBuildHook` and `pnpm` install helpers may be helping things for official plugins, and perhaps `pkgs/by-name/pr/prettier-plugin-jinja-template/package.nix` may need `buildNpmPackage` adjustments. However, skimming your fix I could be wrong
