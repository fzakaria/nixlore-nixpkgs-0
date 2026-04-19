From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.celery: remove pytest-xdist due to hangs w/o sandbox
Date: Sun, 19 Apr 2026 17:44:34 +0000
Message-ID: <511212.rc3107246000@nixpkgs.nixlore.dev>
In-Reply-To: <511212.patch.3b3f29515a28@nixpkgs.nixlore.dev>
References: <511212@nixpkgs.nixlore.dev> <511212.patch.3b3f29515a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511212#discussion_r3107246000
X-GitHub-Login: GaetanLepage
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

Why not, but then definitely leave a comment explaining the reason.
