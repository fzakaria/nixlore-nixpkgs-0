From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-flags: init at 5.2.0
Date: Wed, 18 Mar 2026 15:49:23 +0000
Message-ID: <500984.rc2954448805@nixpkgs.nixlore.dev>
In-Reply-To: <500984.patch.5bbf25571d5c@nixpkgs.nixlore.dev>
References: <500984@nixpkgs.nixlore.dev> <500984.patch.5bbf25571d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500984#discussion_r2954448805
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-flags/default.nix b/pkgs/development/python-modules/django-flags/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  preCheck = ''
> +    export DJANGO_SETTINGS_MODULE=flags.tests.settings
> +  '';
> +
> +  pythonImportsCheck = [ "flags" ];
> +
> +  nativeCheckInputs = [
> +    (django-debug-toolbar.overrideAttrs (old: rec {

Add `django-debug-toolbar_5` to `python3Packages` instead: https://github.com/NixOS/nixpkgs/pull/421201
Is there an upstream issue about this?
