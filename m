From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxdraw: init at 0.2.0
Date: Sat, 31 Jan 2026 14:24:43 +0000
Message-ID: <483951.rc2749617357@nixpkgs.nixlore.dev>
In-Reply-To: <483951.rc2747874256@nixpkgs.nixlore.dev>
References: <483951@nixpkgs.nixlore.dev> <483951.rc2747874256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483951#discussion_r2749617357
X-GitHub-Login: Hythera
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

Hm... my only concern with having `let in` and `finalAttrs` is that it might not be the best thing to do as it could introduce infinite recursion problems in the future. I think someone else with more knowledge of this should comment on this but I'm saying this looks fine from my side for now.
