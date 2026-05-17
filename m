From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Sun, 17 May 2026 00:15:30 +0000
Message-ID: <517473.rc3253773890@nixpkgs.nixlore.dev>
In-Reply-To: <517473.rc3251836656@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev> <517473.rc3251836656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473#discussion_r3253773890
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

Since we already removed the frontend from this let in, I think we only need to move path up, where t was previously, and then we are good to go here.
