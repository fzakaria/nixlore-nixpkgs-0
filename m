From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fixed Odamex & update to 11.0.0
Date: Sun, 20 Jul 2025 08:51:40 +0000
Message-ID: <426850.rc2217705310@nixpkgs.nixlore.dev>
In-Reply-To: <426850.r3035904228@nixpkgs.nixlore.dev>
References: <426850@nixpkgs.nixlore.dev> <426850.r3035904228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426850#discussion_r2217705310
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
> @@ -5,32 +5,52 @@
> [...]
> -  version = "0.9.5";
> +  version = "11.0.0";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/${pname}/${pname}-src-${version}.tar.bz2";
> -    sha256 = "sha256-WBqO5fWzemw1kYlY192v0nnZkbIEVuWmjWYMy+1ODPQ=";
> +    url = "mirror://sourceforge/${pname}/${pname}-src-${version}.tar.gz";
> +    sha256 = "7e4e83ac08546b778ea9e08d5a34a82a0f57f3505bde3ad4aba265a13c1f1387";

```suggestion
    hash = "";
```
Now that you're changing this line, consider
1. changing the attr to `hash` and
2. regenerate the hash itself with Nix (before submitting!) (try to build the package (preferably with `nix-build -A odamex`) and get the correct hash from the error) -- such format is not acceptable in Nixpkgs
