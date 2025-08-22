From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.chromadb: 1.0.12 -> 1.0.20
Date: Fri, 22 Aug 2025 22:29:55 +0000
Message-ID: <435763.rc2294866598@nixpkgs.nixlore.dev>
In-Reply-To: <435763.rc2294828200@nixpkgs.nixlore.dev>
References: <435763@nixpkgs.nixlore.dev> <435763.rc2294828200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435763#discussion_r2294866598
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -188,9 +183,12 @@ buildPythonPackage rec {
>      "-Wignore:PytestCollectionWarning"
>    ];
> 
> +  # Skip the distributed and integration tests
> +  # See https://github.com/chroma-core/chroma/issues/5315
>    preCheck = ''
>      (($(ulimit -n) < 1024)) && ulimit -n 1024
>      export HOME=$(mktemp -d)

Good idea.

I just noticed I added `writableTmpDirAsHomeHook` in #427892 and then forgot to remove the `mktemp`. 🤦🏻‍♀️ 

Push incoming.
