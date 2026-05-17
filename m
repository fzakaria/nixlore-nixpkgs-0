From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Sun, 17 May 2026 00:09:59 +0000
Message-ID: <517473.rc3253768833@nixpkgs.nixlore.dev>
In-Reply-To: <517473.rc3251836656@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev> <517473.rc3251836656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473#discussion_r3253768833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -61,317 +52,328 @@ let
> [...]
> -      pango
> -    ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -      giflib
> +in
> +python.pkgs.buildPythonApplication (
> +  finalAttrs:
> +  let

rec vs finalAttrs is not really about eval time but more about that is makes override/overrideAttrs more predictable and intuitive to use. My main concern here is that we nest the let in into the finalAttrs like that.
