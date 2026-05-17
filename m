From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Sun, 17 May 2026 21:37:26 +0000
Message-ID: <517473.rc3255526666@nixpkgs.nixlore.dev>
In-Reply-To: <517473.rc3251836656@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev> <517473.rc3251836656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473#discussion_r3255526666
X-GitHub-Login: kilyanni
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

Moved it up :+1:

This also means the indent changes are now no longer needed, so the diff is way smaller now
