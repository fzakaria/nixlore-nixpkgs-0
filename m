From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mygpoclient: fix tests on Python 3.14
Date: Mon, 28 Sep 2026 14:09:57 +0000
Message-ID: <567320.rc4123130277@nixpkgs.nixlore.dev>
In-Reply-To: <567320.patch.4fff559589aa@nixpkgs.nixlore.dev>
References: <567320@nixpkgs.nixlore.dev> <567320.patch.4fff559589aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567320#discussion_r4123130277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mygpoclient/default.nix b/pkgs/development/python-modules/mygpoclient/default.nix
> @@ -20,6 +20,13 @@ buildPythonPackage rec {
>      hash = "sha256-g4iPw6i8Gy3kvIjHCyGLJNHNb+osaCmc46hIryrodi8=";
>    };
>  
> +  # Use fork instead of forkserver to avoid server not being started yet
> +  # before test
> +  postPatch = ''
> +    substituteInPlace mygpoclient/http_test.py \

Please try to upstream this
