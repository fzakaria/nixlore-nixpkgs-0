From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pawn-appetit: init at 0.11.0
Date: Sat, 24 Jan 2026 14:04:05 +0000
Message-ID: <483352.rc2724193157@nixpkgs.nixlore.dev>
In-Reply-To: <483352.patch.12eaa179a59e@nixpkgs.nixlore.dev>
References: <483352@nixpkgs.nixlore.dev> <483352.patch.12eaa179a59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483352#discussion_r2724193157
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pawn-appetit/package.nix b/pkgs/by-name/pa/pawn-appetit/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "pawn-appetit";
> +  version = "0.11.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Pawn-Appetit";
> +    repo = "pawn-appetit";
> +    tag = "v${version}";

use `finalAttrs.version` pattern. Also in fetchPnpmDeps, `inherit (finalAttrs) pname version src;`
