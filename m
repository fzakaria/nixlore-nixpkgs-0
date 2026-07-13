From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2.4.3 -> 2.4.5-unstable-2026-06-11, python3Packages.androguard: 4.1.3 -> 4.1.4, gradlew-fdroid: init at 0.0.1-unstable-2026-06-06
Date: Mon, 13 Jul 2026 17:50:30 +0000
Message-ID: <541022.rc3572920919@nixpkgs.nixlore.dev>
In-Reply-To: <541022.rc3566771427@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev> <541022.rc3566771427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022#discussion_r3572920919
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwclient/default.nix b/pkgs/development/python-modules/mwclient/default.nix
> @@ -29,6 +29,12 @@ buildPythonPackage rec {
>      six
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace test/test_client.py \
> +      --replace-fail "import pkg_resources  # part of setuptools" "from importlib.metadata import version as distribution_version" \
> +      --replace-fail 'pkg_resources.require("mwclient")[0].version' 'distribution_version("mwclient")'

Fix is already upstream but is not included in 0.11.0 and the package hasn't been updated in 2 years :cry:
