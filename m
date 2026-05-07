From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-watch: init at 1.2.6
Date: Thu, 07 May 2026 15:16:01 +0000
Message-ID: <515825.rc3202571830@nixpkgs.nixlore.dev>
In-Reply-To: <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
References: <515825@nixpkgs.nixlore.dev> <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515825#discussion_r3202571830
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  fetchFromGitHub,
> +  makeBinaryWrapper,
> +  nodejs,
> +  nix-update-script,
> +}:
> +buildNpmPackage (finalAttrs: {
> +  pname = "elm-watch";
> +  version = "1.2.6";

The derivation wraps `${nodejs}/bin/node` from the Elm scope, but `buildNpmPackage` will still use its own default `nodejs` unless you pass it explicitly (so build-time Node and runtime Node can differ). To keep the build consistent and avoid accidental Node-version mismatches, pass `nodejs = nodejs;` (or `inherit nodejs;`) to `buildNpmPackage` and use the same `nodejs` for the wrapper (e.g., via `lib.getExe nodejs`).
