From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Sat, 16 May 2026 02:19:32 +0000
Message-ID: <517473.rc3251843339@nixpkgs.nixlore.dev>
In-Reply-To: <517473.patch.5a9cb67b6e53@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev> <517473.patch.5a9cb67b6e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473#discussion_r3251843339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -284,9 +280,14 @@ python.pkgs.buildPythonApplication (
>  
>      doCheck = !stdenv.hostPlatform.isDarwin;
>  
> +    # top-level attr to allow overriding with overrideAttrs
> +    frontend = callPackage ./frontend.nix {

This is ugly as it invalidates the cash, doesn't it? With overrideAttrs you should be able to override passthru, too, right?
