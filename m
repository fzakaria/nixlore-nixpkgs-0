From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] playwright: 1.57.0 -> 1.58.2
Date: Sun, 15 Mar 2026 21:03:06 +0000
Message-ID: <498142.rc2937348398@nixpkgs.nixlore.dev>
In-Reply-To: <498142.patch.3bd96aa63b45@nixpkgs.nixlore.dev>
References: <498142@nixpkgs.nixlore.dev> <498142.patch.3bd96aa63b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498142#discussion_r2937348398
X-GitHub-Login: kalekseev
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

@GaetanLepage I believe this will result in a path to the nodejs directory, you should use getExe nodejs to pass path to the binary
