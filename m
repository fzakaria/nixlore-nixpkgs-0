From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-otcextensions: init at 0.32.29
Date: Sun, 08 Mar 2026 18:04:32 +0000
Message-ID: <484546.rc2902205313@nixpkgs.nixlore.dev>
In-Reply-To: <484546.rc2741657592@nixpkgs.nixlore.dev>
References: <484546@nixpkgs.nixlore.dev> <484546.rc2741657592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484546#discussion_r2902205313
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-otcextensions/default.nix b/pkgs/development/python-modules/python-otcextensions/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    keystoneauth1
> +    openstacksdk
> +    osc-lib
> +    oslo-i18n
> +    pbr
> +    python-novaclient
> +    python-openstackclient
> +    requests

Thanks for the review!

Initially, I added `cryptography`, `keystoneauth1`, `pbr`, `requests` to dependencies because they are real direct dependencies based on imports I found in the python-otcextensions sources. IMHO they should be declared in the upstream `requirements.txt` because they are direct dependencies.

I reverted `dependencies` to the strict minimum required = dependencies declared in requirements.txt + dependencies required to make the build pass.
