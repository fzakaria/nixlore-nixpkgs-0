From: "davidlghellin" <davidlghellin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlparams: init at 6.2.0
Date: Tue, 16 Jun 2026 17:54:20 +0000
Message-ID: <532393.rc3422884922@nixpkgs.nixlore.dev>
In-Reply-To: <532393.rc3422868705@nixpkgs.nixlore.dev>
References: <532393@nixpkgs.nixlore.dev> <532393.rc3422868705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532393#discussion_r3422884922
X-GitHub-Login: davidlghellin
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

Not needed here — in nixpkgs, `setuptools` already provides `wheel` via its setup hook, and `nixpkgs-review` builds the package successfully on Python 3.13 and 3.14 without it.
