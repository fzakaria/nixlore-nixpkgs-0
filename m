From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.update-copyright: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Mon, 08 Jun 2026 10:23:09 +0000
Message-ID: <529259.rc3372430716@nixpkgs.nixlore.dev>
In-Reply-To: <529259.rc3370163998@nixpkgs.nixlore.dev>
References: <529259@nixpkgs.nixlore.dev> <529259.rc3370163998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529259#discussion_r3372430716
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/update-copyright/default.nix b/pkgs/development/python-modules/update-copyright/default.nix
> @@ -3,27 +3,34 @@
> [...]
> -  # Has no tests
> -  doCheck = false;
> +  disabled = !isPy3k;
>  
>    src = fetchPypi {
> -    inherit pname version;
> +    inherit (finalAttrs) pname version;
>      sha256 = "17ybdgbdc62yqhda4kfy1vcs1yzp78d91qfhj5zbvz1afvmvdk7z";

Is there an actual advantage gained by converting old hashes to SRI?
