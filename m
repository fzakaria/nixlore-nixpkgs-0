From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchgha: init at 2.4.2
Date: Tue, 21 Oct 2025 07:45:02 +0000
Message-ID: <453872.rc2447077616@nixpkgs.nixlore.dev>
In-Reply-To: <453872.rc2445404493@nixpkgs.nixlore.dev>
References: <453872@nixpkgs.nixlore.dev> <453872.rc2445404493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453872#discussion_r2447077616
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchgha/package.nix b/pkgs/by-name/wa/watchgha/package.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchPypi,
> +}:
> +with python3Packages;
> +buildPythonApplication rec {

To reply less curtly:
* There's no `finalAttrs` function, and it's a convention for overlays/overrides, which isn't relevant here
* `let` has a small readability cost, and although excessive `rec` usage can become confusing, it is commonly enough used that it's a better choice for this specific case
