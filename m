From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] afew: 3.0.1 -> 4.0.1
Date: Tue, 14 Jul 2026 16:44:28 +0000
Message-ID: <541691.rc3580938444@nixpkgs.nixlore.dev>
In-Reply-To: <541691.patch.45d3f8a55637@nixpkgs.nixlore.dev>
References: <541691@nixpkgs.nixlore.dev> <541691.patch.45d3f8a55637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541691#discussion_r3580938444
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/afew/package.nix b/pkgs/by-name/af/afew/package.nix
> @@ -32,7 +32,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      chardet
>      dkimpy
>      notmuch
> -    setuptools
> +    setuptools_80

I really don't like this solution because there could (even in the future) be another dependency that pulls in the default version of stuptools and then there's a conflict.
Is there no patch we can use replacing pkg_resources with importlib.metadata?
