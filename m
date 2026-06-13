From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.2.1 -> 5.2.2, support darwin
Date: Sat, 13 Jun 2026 06:22:23 +0000
Message-ID: <531249.rc3407537967@nixpkgs.nixlore.dev>
In-Reply-To: <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
References: <531249@nixpkgs.nixlore.dev> <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531249#discussion_r3407537967
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -50,50 +55,64 @@ let
> [...]
> -            ''
> -        }
> -
> -        runHook postInstall
> -      '';
> +      nativeBuildInputs = [ makeWrapper ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ undmg ];
> +
> +      sourceRoot = if stdenv.hostPlatform.isDarwin then "." else "charles";

Hardcoding `sourceRoot = \"charles\"` for all non-Darwin builds can break unpacking if the tarball’s top-level directory name changes (or differs between Charles versions). A safer approach is to omit `sourceRoot` for non-Darwin (letting stdenv auto-detect), or make it part of `srcData` (e.g., `srcData.sourceRoot or null`) so each system/version can specify the correct root when needed.
