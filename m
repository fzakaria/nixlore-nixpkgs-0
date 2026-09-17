From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Thu, 17 Sep 2026 15:14:46 +0000
Message-ID: <540351.rc4038489273@nixpkgs.nixlore.dev>
In-Reply-To: <540351.rc4018127601@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev> <540351.rc4018127601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#discussion_r4038489273
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -12,22 +12,32 @@ let
> [...]
> +      gunicorn = prev.gunicorn.overridePythonAttrs (old: {
> +        # Allows Gunicorn to set a meaningful process name
> +        dependencies = (old.dependencies or [ ]) ++ old.optional-dependencies.setproctitle;
> +      });
> +    };
> +  };
>  
>    pythonEnv = python.buildEnv.override {

none I think, fixed
