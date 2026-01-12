From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix `rec-set-dynamic-attrs`
Date: Mon, 12 Jan 2026 20:40:48 +0000
Message-ID: <479126.rc2683842044@nixpkgs.nixlore.dev>
In-Reply-To: <479126.rc2683829991@nixpkgs.nixlore.dev>
References: <479126@nixpkgs.nixlore.dev> <479126.rc2683829991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479126#discussion_r2683842044
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fstar/z3/default.nix b/pkgs/by-name/fs/fstar/z3/default.nix
> @@ -97,12 +97,4 @@ stdenvNoCC.mkDerivation {
> [...]
> -
> -  passthru = rec {
> -    new = fstarNewZ3;
> -    "z3_${lib.replaceStrings [ "." ] [ "_" ] fstarNewZ3.version}" = new;
> -
> -    old = fstarOldZ3;
> -    "z3_${lib.replaceStrings [ "." ] [ "_" ] fstarOldZ3.version}" = old;
> -  };

Yeah. I'd prefer we keep the passthru on this, since it is useful to expose these attributes
