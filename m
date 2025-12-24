From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beetcamp: move beets dependency to `nativeBuildInputs`
Date: Wed, 24 Dec 2025 07:08:06 +0000
Message-ID: <473678.rc2644978032@nixpkgs.nixlore.dev>
In-Reply-To: <473678.patch.a50d2a7f7cca@nixpkgs.nixlore.dev>
References: <473678@nixpkgs.nixlore.dev> <473678.patch.a50d2a7f7cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473678#discussion_r2644978032
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beetcamp/default.nix b/pkgs/development/python-modules/beetcamp/default.nix
> @@ -58,7 +61,16 @@ buildPythonPackage {
>      "test_get_html"
>    ];
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    updateScript = nix-update-script { };

This is not needed for projects that use standard GitHub releases etc. [`nixpkgs-update`](https://github.com/nix-community/nixpkgs-update) and [`nix-update`](https://github.com/Mic92/nix-update) should be able to detect the releases of these packages just fine.
