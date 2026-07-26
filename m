From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inline-snapshot: 0.34.2 -> 0.36.0
Date: Sun, 26 Jul 2026 18:32:40 +0000
Message-ID: <543695.rc3653147725@nixpkgs.nixlore.dev>
In-Reply-To: <543695.rc3615522266@nixpkgs.nixlore.dev>
References: <543695@nixpkgs.nixlore.dev> <543695.rc3615522266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543695#discussion_r3653147725
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
> @@ -62,16 +76,19 @@ buildPythonPackage rec {
> [...]
> -  ];
> +  # upstream's non-interactive CI mode
> +  pytestFlags = [ "--inline-snapshot=disable" ];
> +
> +  # broken by pytest 9 assert rewriting
> +  disabledTests = [ "test_unknown_flag" ];
> +
> +  passthru.updateScript = nix-update-script { };

Deleted.
