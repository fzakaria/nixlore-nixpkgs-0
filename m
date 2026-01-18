From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: switch to finalAttrs pattern #1
Date: Sun, 18 Jan 2026 19:59:31 +0000
Message-ID: <481410.rc2702684729@nixpkgs.nixlore.dev>
In-Reply-To: <481410.r3675736589@nixpkgs.nixlore.dev>
References: <481410@nixpkgs.nixlore.dev> <481410.r3675736589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481410#discussion_r2702684729
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aiger/package.nix b/pkgs/by-name/ai/aiger/package.nix
> @@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
>          includedir = "@includedir@";
>          libdir = "@libdir@";
>        };
> -      inherit (meta) description;
> +      inherit (finalAttrs.meta) description;

The `inherit (finalAttrs.meta) description;` syntax creates a circular reference. The `meta` attribute is being defined in the same attribute set, and referencing it via `finalAttrs.meta` while constructing the pkgconfigItem will cause evaluation issues. The description should be defined separately or duplicated here.
