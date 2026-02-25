From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mitmproxy: fix build error and aioquic dependency issue
Date: Wed, 25 Feb 2026 21:47:22 +0000
Message-ID: <494138.rc2855681203@nixpkgs.nixlore.dev>
In-Reply-To: <494138.rc2855571539@nixpkgs.nixlore.dev>
References: <494138@nixpkgs.nixlore.dev> <494138.rc2855571539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494138#discussion_r2855681203
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -102,6 +122,10 @@ buildPythonPackage rec {
>  
>    preCheck = ''
>      export HOME=$(mktemp -d)
> +
> +    # Pytest does not work due to this config option name
> +    substituteInPlace /build/source/pyproject.toml \

true, my bad
