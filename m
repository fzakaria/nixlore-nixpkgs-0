From: "jpalharini" <jpalharini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimme-aws-creds: pin okta version
Date: Thu, 19 Mar 2026 16:50:25 +0000
Message-ID: <494062.rc2961377770@nixpkgs.nixlore.dev>
In-Reply-To: <494062.rc2924694772@nixpkgs.nixlore.dev>
References: <494062@nixpkgs.nixlore.dev> <494062.rc2924694772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494062#discussion_r2961377770
X-GitHub-Login: jpalharini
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

I'll change the comment, no worries.

For your second point, I'm sorry, I didn't quite get it. What would be the alternative to `overridePythonAttrs`?
