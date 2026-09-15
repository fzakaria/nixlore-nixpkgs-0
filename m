From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Tue, 15 Sep 2026 16:55:22 +0000
Message-ID: <540351.rc4018120211@nixpkgs.nixlore.dev>
In-Reply-To: <540351.patch.0f343cd78aff@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev> <540351.patch.0f343cd78aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#discussion_r4018120211
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -12,22 +12,32 @@ let
> [...]
> +  );
> +  python = finalPackage.python.override {
> +    packageOverrides = _final: prev: {
> +      gunicorn = prev.gunicorn.overridePythonAttrs (old: {
> +        # Allows Gunicorn to set a meaningful process name
> +        dependencies = (old.dependencies or [ ]) ++ old.optional-dependencies.setproctitle;
> +      });
> +    };

```suggestion
      weblate = (cfg.package.override { python3 = _final; }).overridePythonAttrs (old: ...
    };
```
