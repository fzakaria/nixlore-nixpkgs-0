From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] canaille: 0.2.7 -> 0.3.6
Date: Thu, 17 Sep 2026 15:25:58 +0000
Message-ID: <534234.rc4038623474@nixpkgs.nixlore.dev>
In-Reply-To: <534234.rc4017949378@nixpkgs.nixlore.dev>
References: <534234@nixpkgs.nixlore.dev> <534234.rc4017949378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534234#discussion_r4038623474
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/canaille.nix b/nixos/modules/services/security/canaille.nix
> @@ -28,26 +29,36 @@ let
> [...]
> +      ];
> +    })
> +  );
> +  python = finalPackage.python.override {
> +    packageOverrides = _final: prev: {
> +      gunicorn = prev.gunicorn.overridePythonAttrs (old: {
> +        # Allows Gunicorn to set a meaningful process name
> +        dependencies = (old.dependencies or [ ]) ++ old.optional-dependencies.setproctitle;

like override everything in packageOverrides and remove finalPackage? Sounds good, did that.
