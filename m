From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inline-snapshot: 0.34.2 -> 0.36.0
Date: Sun, 26 Jul 2026 18:35:17 +0000
Message-ID: <543695.rc3653152412@nixpkgs.nixlore.dev>
In-Reply-To: <543695.rc3615564175@nixpkgs.nixlore.dev>
References: <543695@nixpkgs.nixlore.dev> <543695.rc3615564175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543695#discussion_r3653152412
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
> @@ -62,16 +76,19 @@ buildPythonPackage rec {
> [...]
>    pythonImportsCheck = [ "inline_snapshot" ];
>  
> -  disabledTestPaths = [
> -    # Tests don't play nice with pytest-xdist
> -    "tests/test_typing.py"
> -  ];
> +  # upstream's non-interactive CI mode
> +  pytestFlags = [ "--inline-snapshot=disable" ];

I was seemingly randomly running into hangs waiting for interactive inputs when I was testing this out. No idea why, and I stopped being able to reproduce it, so it's probably a me-problem. Deleted.
