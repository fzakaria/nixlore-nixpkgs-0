From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:02:42 +0000
Message-ID: <525997.rc3376616239@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376616239
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protoscan/default.nix b/pkgs/development/python-modules/protoscan/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ThalesGroup";
> +    repo = "prototools";
> +    tag = "prototext-v${version}";
> +    hash = "sha256-atZa25hjH9YE2nkEdZxleH4i+/ETE476TLOvQsm2wos=";
> +  };

This package (and the other newly added Python modules) re-fetch the same upstream `prototools` source independently, while the PR also introduces `pkgs/by-name/pr/prototools/src.nix`. Consider plumbing the shared `src` through (e.g., add a `src` argument to these module expressions and pass it from `python-packages.nix`) so fixtures and Python/Rust builds can’t accidentally drift to different tags/hashes during future updates.
