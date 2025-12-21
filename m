From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libparse-python: init at 0-unstable-2025-12-15
Date: Sun, 21 Dec 2025 06:44:24 +0000
Message-ID: <471693.rc2637625984@nixpkgs.nixlore.dev>
In-Reply-To: <471693.patch.3c05bbcfd5d0@nixpkgs.nixlore.dev>
References: <471693@nixpkgs.nixlore.dev> <471693.patch.3c05bbcfd5d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471693#discussion_r2637625984
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libparse-python/package.nix b/pkgs/development/python-modules/libparse-python/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    substituteInPlace yosys/passes/techmap/libparse.cc \
> +        --replace-fail \
> +          "void LibertyParser::error" \
> +          "__attribute__((weak)) void LibertyParser::error" \
> +  '';
> +  nativeBuildInputs = [
> +    perl
> +  ];

We don't need the `perl` dependency anymore as it was only used to substitute strings, which we're doing now with `substituteInPlace`


```suggestion
```
