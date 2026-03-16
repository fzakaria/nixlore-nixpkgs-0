From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Mon, 16 Mar 2026 04:00:20 +0000
Message-ID: <478011.rc2938021903@nixpkgs.nixlore.dev>
In-Reply-To: <478011.patch.9b846c356336@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.patch.9b846c356336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2938021903
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -0,0 +1,291 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  nativeCheckInputs = with python3.pkgs; [
> +    django-test-migrations
> +    pytest-django
> +    pytest-env
> +    pytestCheckHook

It doesn't make sense to use `pytestCheckHook` but override `checkPhase`.
