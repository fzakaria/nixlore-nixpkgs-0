From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.celery: remove pytest-xdist due to hangs w/o sandbox
Date: Sun, 19 Apr 2026 23:37:08 +0000
Message-ID: <511212.rc3107691153@nixpkgs.nixlore.dev>
In-Reply-To: <511212.rc3107246000@nixpkgs.nixlore.dev>
References: <511212@nixpkgs.nixlore.dev> <511212.rc3107246000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511212#discussion_r3107691153
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
> @@ -154,9 +154,11 @@ buildPythonPackage (finalAttrs: {
>      pytest-celery
>      pytest-click
>      pytest-timeout
> -    pytest-xdist
>      pytestCheckHook
>    ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    pytest-xdist

Pushed. (I had squashed an empty commit instead of the proper one)
