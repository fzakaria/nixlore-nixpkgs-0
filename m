From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxdraw: init at 0.2.0
Date: Sat, 31 Jan 2026 14:33:54 +0000
Message-ID: <483951.rc2749626231@nixpkgs.nixlore.dev>
In-Reply-To: <483951.rc2747874256@nixpkgs.nixlore.dev>
References: <483951@nixpkgs.nixlore.dev> <483951.rc2747874256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483951#discussion_r2749626231
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxdraw/package.nix b/pkgs/by-name/ox/oxdraw/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (
> +  finalAttrs:
> +
> +  let
> +    frontend = buildNpmPackage {

Hm, how do you suppose this could lead to recursion issues? At least right now the chain is `finalAttrs.src`/`version` -> `frontend` -> `finalAttrs.env.OXDRAW_BUNDLED_WEB_DIST` and I don't see how any normal changes would create cycles there
