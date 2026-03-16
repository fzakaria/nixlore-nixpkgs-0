From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] playwright: 1.57.0 -> 1.58.2
Date: Mon, 16 Mar 2026 00:28:48 +0000
Message-ID: <498142.rc2937628770@nixpkgs.nixlore.dev>
In-Reply-To: <498142.rc2937348398@nixpkgs.nixlore.dev>
References: <498142@nixpkgs.nixlore.dev> <498142.rc2937348398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498142#discussion_r2937628770
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -36,42 +47,39 @@ buildPythonPackage rec {
>      # - The setup script, which would try to download the driver package from
>      #   a CDN and patch wheels so that they include it. We don't want this
>      #   we have our own driver build.
> -    ./driver-location.patch
> +    (replaceVars ./driver-location.patch {
> +      driver = "${driver}/cli.js";
> +      inherit nodejs;

Indeed. Fixed/
