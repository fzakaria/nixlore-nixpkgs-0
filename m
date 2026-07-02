From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimme-aws-creds: pin okta version
Date: Thu, 02 Jul 2026 17:19:15 +0000
Message-ID: <494062.rc3514938766@nixpkgs.nixlore.dev>
In-Reply-To: <494062.rc2924694772@nixpkgs.nixlore.dev>
References: <494062@nixpkgs.nixlore.dev> <494062.rc2924694772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494062#discussion_r3514938766
X-GitHub-Login: FliegendeWurst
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

I think the alternative would be to create `python3Packages.okta_2`
