From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.firedrake-fiat: 2025.4.0 -> 2025.4.1
Date: Thu, 04 Sep 2025 09:04:37 +0000
Message-ID: <439362.rc2321355188@nixpkgs.nixlore.dev>
In-Reply-To: <439362.rc2321015481@nixpkgs.nixlore.dev>
References: <439362@nixpkgs.nixlore.dev> <439362.rc2321015481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439362#discussion_r2321355188
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firedrake-fiat/default.nix b/pkgs/development/python-modules/firedrake-fiat/default.nix
> @@ -14,15 +14,14 @@
> [...]
> -    repo = "fiat";
> -    tag = version;
> -    hash = "sha256-i+hDpeg4SYRF7OK6uh1p1gVscyuJ4FjmyUUiLR7P7/A=";
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "firedrake_fiat";
> +    hash = "sha256-63VLNSA5CirYJttl/hj+VnCSQdkwgFFGSOiTOYmc9Ac=";
>    };

I don't know wether `--version-regex` uses a full match or a partial match, but `"^([0-9.]0)$` could work, the best way is to test it by "downgrading" the package then testin the script with i.e. `nix-update -u`
