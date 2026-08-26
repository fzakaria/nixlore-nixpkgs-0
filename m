From: "sebfried" <sebfried@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buzz-cli: init at 0.1.0-unstable-2026-08-27
Date: Wed, 26 Aug 2026 16:52:18 +0000
Message-ID: <549341.rc3864882988@nixpkgs.nixlore.dev>
In-Reply-To: <549341.rc3792051529@nixpkgs.nixlore.dev>
References: <549341@nixpkgs.nixlore.dev> <549341.rc3792051529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549341#discussion_r3864882988
X-GitHub-Login: sebfried
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buzz-cli/package.nix b/pkgs/by-name/bu/buzz-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  cargoHash = "sha256-5dscMwSf9EXaQMhZR1sZg9VPKJ63PD/EpALPWaNxM3A=";
> +  cargoBuildFlags = [ "--package=buzz-cli" ];
> +  cargoTestFlags = [ "--package=buzz-cli" ];
> +
> +  # reqwest initializes its rustls client in tests and needs a CA bundle.
> +  nativeCheckInputs = [ cacert ];
> +

Added `__darwinAllowLocalNetworking = true;`. The exact updated package now builds on `aarch64-darwin`, with 367 tests passing, 0 failing, and one intentionally ignored doctest.

Automation/AI disclosure: OpenAI Codex (gpt-5.6-sol) assisted with drafting this reply. I reviewed it and accept responsibility for its contents.
