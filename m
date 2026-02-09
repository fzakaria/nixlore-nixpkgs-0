From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pymcuprog: init at 3.19.4.61, pyedbglib: init at 2.24.2.18
Date: Mon, 09 Feb 2026 14:19:20 +0000
Message-ID: <488386.rc2782906874@nixpkgs.nixlore.dev>
In-Reply-To: <488386.patch.12c68a34acef@nixpkgs.nixlore.dev>
References: <488386@nixpkgs.nixlore.dev> <488386.patch.12c68a34acef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488386#discussion_r2782906874
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pymcuprog/package.nix b/pkgs/by-name/py/pymcuprog/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    pyserial
> +    intelhex
> +    pyyaml
> +    appdirs
> +    pyedbglib
> +  ];
> +

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
  ];
  pythonImportsCheck = [ "pymcuprog" ];
```
Make tests work using [pytestCheckHook](https://nixos.org/manual/nixpkgs/stable/#using-pytestcheckhook)
Also use [pythonImportsCheck](https://nixos.org/manual/nixpkgs/stable/#using-pythonimportscheck)
