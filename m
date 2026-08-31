From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dissononce: migrate to pyproject
Date: Mon, 31 Aug 2026 22:17:40 +0000
Message-ID: <558009.rc3898900334@nixpkgs.nixlore.dev>
In-Reply-To: <558009.patch.2264e8d10ce9@nixpkgs.nixlore.dev>
References: <558009@nixpkgs.nixlore.dev> <558009.patch.2264e8d10ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558009#discussion_r3898900334
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dissononce/default.nix b/pkgs/development/python-modules/dissononce/default.nix
> @@ -2,36 +2,43 @@
> [...]
>    };
>  
> +  build-system = [ setuptools ];
> +
>    nativeCheckInputs = [ pytest ];
>    checkPhase = ''
>      HOME=$(mktemp -d) py.test tests/
>    '';

use `pytestCheckHook`+`writableTmpDirAsHomeHook`
