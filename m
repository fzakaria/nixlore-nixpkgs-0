From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetro-tui: init at 3.6.1
Date: Tue, 24 Feb 2026 11:00:33 +0000
Message-ID: <493620.rc2846151921@nixpkgs.nixlore.dev>
In-Reply-To: <493620.patch.53b7c86bdad5@nixpkgs.nixlore.dev>
References: <493620@nixpkgs.nixlore.dev> <493620.patch.53b7c86bdad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493620#discussion_r2846151921
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "tetro-tui";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Strophox";
> +    repo = "tetro-tui";
> +    rev = "38adbc5d1e40336189b1ea9cc6145351600bc313";
> +    hash = "sha256-GLpleTJi/921va4zMeirNUbN1yTODIn7lnrwJMLTVnc=";

The package version is set to "1.1.0", but the source is pinned to a raw Git commit (not an annotated/tagged release). This also conflicts with the PR title indicating an "1.1.0-unstable-2026-02-23" version. Please align `version` and `src.rev` to reflect the actual upstream release scheme (e.g., use a tag like `rev = "v${version}"` when packaging a release, or use an `*-unstable-YYYY-MM-DD` version when pinning an unreleased commit).
