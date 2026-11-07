From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] localstack: 4.13.0 -> 2026.8.2
Date: Sat, 07 Nov 2026 12:01:43 +0000
Message-ID: <582741.rc4501618485@nixpkgs.nixlore.dev>
In-Reply-To: <582741.patch.c904a114cd94@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev> <582741.patch.c904a114cd94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741#discussion_r4501618485
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
> @@ -1,26 +1,23 @@
> [...]
>    };
>  
> -  build-system = with python3.pkgs; [
> -    setuptools
> -    setuptools-scm
> -  ];
> -
>    propagatedBuildInputs = with python3.pkgs; [

dependencies don't match the wheel's `Requires-Dist`, checked against the PyPI metadata (https://pypi.org/pypi/localstack/2026.8.2/json):

add python-dateutil explicitly, since it's a hard requirement currently satisfied only through boto3. Drop apispec, build and tailer.
