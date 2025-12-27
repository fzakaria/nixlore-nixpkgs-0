From: "SkamDart" <SkamDart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.groupie: init at 0.2.1
Date: Sat, 27 Dec 2025 03:05:37 +0000
Message-ID: <474368.rc2648830809@nixpkgs.nixlore.dev>
In-Reply-To: <474368.rc2648407715@nixpkgs.nixlore.dev>
References: <474368@nixpkgs.nixlore.dev> <474368.rc2648407715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474368#discussion_r2648830809
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/groupie/default.nix b/pkgs/development/python-modules/groupie/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "groupie";
> +  version = "0.2.1";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.13";

I was able to relax it to Python 3.12 but anything before that fails with invalid syntax errors e.g.

```bash
       >   File "/nix/store/54vlzrnpx3if1601bsmmdn9bx39kiaq2-python3.11-groupie-0.2.1/lib/python3.11/site-packages/groupie/__init__.py", line 12
       >     class Groupie[T: Exception](contextlib.suppress, ABC):
       >                  ^
       > SyntaxError: invalid syntax
       For full logs, run:
         nix log /nix/store/4ya47l4d6cw0bgahaik5k6rkz3hdl88m-python3.11-groupie-0.2.1.drv
```

I originally had 3.13 since that's the author supported [.python-version](https://github.com/mawildoer/groupie/commit/4d714e9f4d3eb032ac3b306e951911a01b4578e0)
