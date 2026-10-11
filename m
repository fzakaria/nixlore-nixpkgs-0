From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Sun, 11 Oct 2026 06:29:15 +0000
Message-ID: <501051.rc4240531730@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc4239607326@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc4239607326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r4240531730
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-decorator-include/default.nix b/pkgs/development/python-modules/django-decorator-include/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  dependencies = [
> +    django
> +    django-appconf
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ./runtests.sh

I looked at what other packages are doing with pytest-django and tried adding pytest-django and pytestCheckHook to nativeBuildInputs and set DJANGO_SETTINGS_MODULE in preCheck. It doesn't work, pytest can't find any tests.

I don't know if this is expected to work, as django-decorator-include doesn't seem to be using pytest at all.
