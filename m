From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-olm: init at 1.0.0
Date: Thu, 31 Jul 2025 00:58:40 +0000
Message-ID: <429561.rc2244129743@nixpkgs.nixlore.dev>
In-Reply-To: <429561.rc2243516626@nixpkgs.nixlore.dev>
References: <429561@nixpkgs.nixlore.dev> <429561.rc2243516626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429561#discussion_r2244129743
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-olm/package.nix b/pkgs/by-name/fo/fosrl-olm/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +# versionCheckHook,
> +}:
> +
> +buildGoModule rec {
> +  pname = "olm";

_God I fucking despise GitHub. It duplicated my reply here and then deleted both copies when I deleted the duplicate._

This is correct as is. `pname`'s priority of matching the upstream name is higher than it matching the attribute name. In fact, it's the other way around: the attribute name needs to match `pname`, except in cases where the `pname` is an invalid attribute name, like it is here.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#conventions
