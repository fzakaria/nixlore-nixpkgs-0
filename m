From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimme-aws-creds: pin okta version
Date: Thu, 12 Mar 2026 13:37:16 +0000
Message-ID: <494062.rc2924694772@nixpkgs.nixlore.dev>
In-Reply-To: <494062.patch.845273271a2d@nixpkgs.nixlore.dev>
References: <494062@nixpkgs.nixlore.dev> <494062.patch.845273271a2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494062#discussion_r2924694772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gimme-aws-creds/package.nix b/pkgs/by-name/gi/gimme-aws-creds/package.nix
> @@ -3,12 +3,33 @@
> [...]
>  }:
> 
> -python3.pkgs.buildPythonApplication (finalAttrs: {
> +let
> +  python =
> +    let
> +      packageOverrides = _: super: {
> +        # okta>=2.9.0,<3.0.0 (see requirements.txt)

We do not take version pins in python for much, please change the comment that the major update broke xyz and we cannot upgrade because of that.

Also The package should probably be next to the real okta package without an overridePythonAttrs  like here.
