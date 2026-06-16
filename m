From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlparams: init at 6.2.0
Date: Tue, 16 Jun 2026 17:51:45 +0000
Message-ID: <532393.rc3422868705@nixpkgs.nixlore.dev>
In-Reply-To: <532393.patch.1baaebca9486@nixpkgs.nixlore.dev>
References: <532393@nixpkgs.nixlore.dev> <532393.patch.1baaebca9486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532393#discussion_r3422868705
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlparams/default.nix b/pkgs/development/python-modules/sqlparams/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-N0SirRb3EpPbZQWyH9Uim0dXSJqbCfNVNlahrpe6fKU=";
> +  };
> +
> +  build-system = [ setuptools ];

For PEP 517/`pyproject = true` builds, the build backend typically needs `wheel` available to successfully build a wheel artifact. Consider adding `wheel` to `build-system` (and adding it to the function arguments) to avoid build failures in the PEP 517 build phase.
