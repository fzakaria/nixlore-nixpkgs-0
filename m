From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Wed, 01 Jul 2026 16:25:05 +0000
Message-ID: <517473.rc3507548415@nixpkgs.nixlore.dev>
In-Reply-To: <517473.rc3507426745@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev> <517473.rc3507426745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473#discussion_r3507548415
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -266,7 +264,7 @@ python.pkgs.buildPythonApplication rec {
>  
>    installPhase =
>      let
> -      pythonPath = python.pkgs.makePythonPath dependencies;
> +      pythonPath = python.pkgs.makePythonPath finalAttrs.propagatedBuildInputs;

Oh yeah, you're right, good to know! Updated

Same thing also shows up in the respective module, changed it over to use passthru there too
