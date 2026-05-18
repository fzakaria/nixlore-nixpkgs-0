From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inventree: Init at 1.2.6
Date: Mon, 18 May 2026 06:09:20 +0000
Message-ID: <506315.rc3256687632@nixpkgs.nixlore.dev>
In-Reply-To: <506315.patch.f41372db10f7@nixpkgs.nixlore.dev>
References: <506315@nixpkgs.nixlore.dev> <506315.patch.f41372db10f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506315#discussion_r3256687632
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -0,0 +1,308 @@
> [...]
> +    in
> +    ''
> +      runHook preInstall
> +
> +      # Don't need to bother with a non-maintained library from ages ago
> +      substituteInPlace src/backend/InvenTree/InvenTree/settings.py --replace-fail "django_slowtests.testrunner.DiscoverSlowestTestsRunner" "django.test.runner.DiscoverRunner"
> +
> +      mkdir -p $out/lib/${pname}/src/backend/InvenTree/web/

```suggestion
      mkdir -p $out/lib/inventree/src/backend/InvenTree/web/
```
https://github.com/NixOS/nixpkgs/issues/277994
