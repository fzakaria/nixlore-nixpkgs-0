From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Thu, 11 Jun 2026 15:28:11 +0000
Message-ID: <501051.rc3397157589@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc3384822829@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc3384822829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3397157589
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-decorator-include/default.nix b/pkgs/development/python-modules/django-decorator-include/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dependencies = [
> +    django
> +    django-appconf
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ./runtests.sh

I don't think this works. I tried it but pytest couldn't find any tests. Upstream calls `python -m django test --settings=tests.settings tests` instead of `python -m pytest`.
We could inline that call but I think when upstream is already providing a script to run the tests then it's good to use it. If something changes about how the tests get run we won't need to change this again.
