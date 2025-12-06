From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.debugpy: make src reproducible
Date: Sat, 06 Dec 2025 10:53:46 +0000
Message-ID: <468328.rc2594723000@nixpkgs.nixlore.dev>
In-Reply-To: <468328.patch.a2457971717b@nixpkgs.nixlore.dev>
References: <468328@nixpkgs.nixlore.dev> <468328.patch.a2457971717b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468328#discussion_r2594723000
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -32,15 +32,20 @@ buildPythonPackage rec {
> [...]
> +    #
> +    # - https://git-scm.com/docs/gitattributes#_export_subst and
> +    # - https://github.com/microsoft/debugpy/blob/v1.8.17/src/debugpy/_version.py#L24-L30
> +    postFetch = ''
> +      sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${src.tag})"/' "$out/src/debugpy/_version.py"
> +    '';
> +
>      hash = "sha256-eAiCtSJUqLASapxnYCyq1UCiGz6QmKQum7Vs3MoU1s8=";

Have you tried that the hash didn't change?
