From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymssql: 2.3.7 -> 2.3.11
Date: Tue, 27 Jan 2026 05:57:55 +0000
Message-ID: <468638.rc2730387656@nixpkgs.nixlore.dev>
In-Reply-To: <468638.patch.eb053efcd749@nixpkgs.nixlore.dev>
References: <468638@nixpkgs.nixlore.dev> <468638.patch.eb053efcd749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468638#discussion_r2730387656
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
> @@ -16,17 +16,16 @@
> [...]
> -    hash = "sha256-Xm15x7HOxArr7EsJnG5EXMqsJFGeXnZ7SaTm9IwIflA=";
> +    hash = "sha256-TobCj6caZto6iVhLFrad7An+2X/q236vSHxwSTZT/GM=";
>    };
> 
>    postPatch = ''
> -    substituteInPlace pyproject.toml \
> -      --replace-fail "setuptools>=54.0,<70.3" "setuptools>=54.0"
> +    sed -i '/standard-distutils/d' pyproject.toml

Use `substituteInPlace`.
