From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lha: 1.14i-unstable-2024-11-27 -> 1.14i-unstable-2026-01-01
Date: Thu, 04 Jun 2026 09:10:24 +0000
Message-ID: <516861.rc3354821236@nixpkgs.nixlore.dev>
In-Reply-To: <516861.patch.3cc50f486709@nixpkgs.nixlore.dev>
References: <516861@nixpkgs.nixlore.dev> <516861.patch.3cc50f486709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516861#discussion_r3354821236
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lh/lha/package.nix b/pkgs/by-name/lh/lha/package.nix
> @@ -3,21 +3,29 @@
> [...]
> +    rev = "86094cb56aba34de45668f39f74fcfb61e9d7fb6";
> +    hash = "sha256-ckzcCvt5v6rBcp9n8XXzgS2XkURbO8bsqTURGLRzpAU=";
>    };
>  
>    nativeBuildInputs = [ autoreconfHook ];
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = lha;

I think it would be preferable to use `finalAttrs.finalPackage` here.
