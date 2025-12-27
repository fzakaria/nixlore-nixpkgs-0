From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasso: 2.8.2 -> 2.9.0
Date: Sat, 27 Dec 2025 09:36:52 +0000
Message-ID: <474281.rc2649055943@nixpkgs.nixlore.dev>
In-Reply-To: <474281.rc2648496509@nixpkgs.nixlore.dev>
References: <474281@nixpkgs.nixlore.dev> <474281.rc2648496509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474281#discussion_r2649055943
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasso/package.nix b/pkgs/by-name/la/lasso/package.nix
> @@ -19,31 +19,25 @@
> [...]
> -  src = fetchurl {
> -    url = "https://dev.entrouvert.org/lasso/lasso-${version}.tar.gz";
> -    hash = "sha256-ahgxv9v49CTHUIq6R7BF1RNB7A/ekSLziwuGsJbvUz4=";
> +  src = fetchFromGitea {
> +    domain = "git.entrouvert.org";
> +    owner = "entrouvert";
> +    repo = "lasso";
> +    rev = "v${version}";

Ideally it should but the download fails with a 404. It looks like release tag tarballs are not available on the same URLs.
