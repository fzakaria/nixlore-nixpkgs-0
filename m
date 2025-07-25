From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Fri, 25 Jul 2025 17:58:05 +0000
Message-ID: <427615.rc2231719533@nixpkgs.nixlore.dev>
In-Reply-To: <427615.rc2229984662@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.rc2229984662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2231719533
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,126 @@
> +{
> +  version ? "0.53",
> +  pkgs ? import <nixpkgs> { },
> +  ...
> +}:

Heh yeah I _should've_ cleaned that private testing stuff prior to publicly publishing :facepalm:

Due to how tightly coupled the downloaded archives are with `sed-scripts` though I think it might be safer to hard-code the `version` within `default.nix:mkDerivation`...  locally I mistakenly went from `0.53` to `0.54`, without updating `sed-scripts`, and burned a whole lotta time chasing syntax errors x-)
