From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reuse: fix build
Date: Fri, 30 Oct 2026 02:17:16 +0000
Message-ID: <579232.rc4419840336@nixpkgs.nixlore.dev>
In-Reply-To: <579232.rc4416052607@nixpkgs.nixlore.dev>
References: <579232@nixpkgs.nixlore.dev> <579232.rc4416052607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579232#discussion_r4419840336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reuse/default.nix b/pkgs/development/python-modules/reuse/default.nix
> @@ -40,9 +41,14 @@ buildPythonPackage (finalAttrs: {
> [...]
> -    "man"
> +    # "man"
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace docs/conf.py \
> +      --replace-fail '("https://docs.python.org/3", None)' "(\"https://docs.python.org/3\", \"$(ls ${python.doc}/share/doc/python*/html/objects.inv)\")"
> +  '';

That should at least be an extra commit
