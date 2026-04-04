From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inventree: Init at 1.2.6
Date: Sat, 04 Apr 2026 04:21:20 +0000
Message-ID: <506315.rc3035098311@nixpkgs.nixlore.dev>
In-Reply-To: <506315.patch.f41372db10f7@nixpkgs.nixlore.dev>
References: <506315@nixpkgs.nixlore.dev> <506315.patch.f41372db10f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506315#discussion_r3035098311
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -0,0 +1,308 @@
> [...]
> +
> +    pushd src/backend/InvenTree &>/dev/null
> +    ${python3.interpreter} ./manage.py check
> +    ${python3.interpreter} ./manage.py migrate
> +    ${python3.interpreter} ./manage.py compilemessages
> +
> +    ${python3.interpreter} ./manage.py test --parallel --failfast
> +    popd

```suggestion
    popd &>/dev/null
```
