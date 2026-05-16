From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Sat, 16 May 2026 14:39:32 +0000
Message-ID: <517473.rc3252947456@nixpkgs.nixlore.dev>
In-Reply-To: <517473.rc3251836656@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev> <517473.rc3251836656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473#discussion_r3252947456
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

Before it was using rec, so at least this should reduce eval times I think?
