From: "maximumstock" <maximumstock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add hoymiles-wifi & ha-hoymiles-wifi packages
Date: Mon, 29 Dec 2025 16:29:43 +0000
Message-ID: <474630.rc2651329404@nixpkgs.nixlore.dev>
In-Reply-To: <474630.rc2649338401@nixpkgs.nixlore.dev>
References: <474630@nixpkgs.nixlore.dev> <474630.rc2649338401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474630#discussion_r2651329404
X-GitHub-Login: maximumstock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hoymiles-wifi/default.nix b/pkgs/development/python-modules/hoymiles-wifi/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    pkgs.python3Packages.cryptography
> +  ];
> +
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "hoymiles_wifi" ];
> +
> +  meta = {

Thank you for your help! It should be cleaned up now.

One issue I ran into with the Python package but not the HA package is that constructing the changelog URI results in an error, like [in this pipeline](https://github.com/NixOS/nixpkgs/actions/runs/20574499487/job/59088434586).

I ended up using `changelog = "https://github.com/suaveolent/hoymiles-wifi/releases/tag/${src.rev}";` which seems to work.
