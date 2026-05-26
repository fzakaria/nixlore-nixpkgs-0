From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.virtualenv-clone: migrate to pyproject
Date: Tue, 26 May 2026 00:39:11 +0000
Message-ID: <524182.rc3300489047@nixpkgs.nixlore.dev>
In-Reply-To: <524182.patch.aa74ca8c8a81@nixpkgs.nixlore.dev>
References: <524182@nixpkgs.nixlore.dev> <524182.patch.aa74ca8c8a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524182#discussion_r3300489047
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv-clone/default.nix b/pkgs/development/python-modules/virtualenv-clone/default.nix
> @@ -4,20 +4,23 @@
> [...]
>      hash = "sha256-qrN74IwLRqiVPxU8gVhdiM34yBmiS/5ot07uroYPDVw=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    postPatch = ''
>      substituteInPlace tests/__init__.py \
>        --replace-fail "'virtualenv'" "'${virtualenv}/bin/virtualenv'" \

Let use `lib.getExe` here :)
