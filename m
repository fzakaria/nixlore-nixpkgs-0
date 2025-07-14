From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docutils: Fix upstream URL (repo.or.cz -> sourceforge)
Date: Mon, 14 Jul 2025 14:50:22 +0000
Message-ID: <425098.rc2205138460@nixpkgs.nixlore.dev>
In-Reply-To: <425098.rc2205072186@nixpkgs.nixlore.dev>
References: <425098@nixpkgs.nixlore.dev> <425098.rc2205072186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425098#discussion_r2205138460
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
> @@ -17,12 +17,9 @@ let
> [...]
>  
> -    disabled = pythonOlder "3.7";
> -
> -    src = fetchFromRepoOrCz {
> -      repo = "docutils";
> -      rev = "docutils-${version}";
> -      hash = "sha256-Q+9yW+BYUEvPYV504368JsAoKKoaTZTeKh4tVeiNv5Y=";
> +    src = fetchurl {

I suspect the note may already be out of date, or possibly mitigated by the fact that `fetchurl = fetchurlBool` during the bootstrap?

My change from `fetchFromRepoOrCz` to `fetchurl` should not cause problems, given that `fetchFromRepoOrCz` already uses `fetchurl` (via `fetchzip`).
