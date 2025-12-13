From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] minimal-bootstrap: Support x86_64-linux
Date: Sat, 13 Dec 2025 03:21:35 +0000
Message-ID: <469294.rc2616026253@nixpkgs.nixlore.dev>
In-Reply-To: <469294.patch.839e2de5d856@nixpkgs.nixlore.dev>
References: <469294@nixpkgs.nixlore.dev> <469294.patch.839e2de5d856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469294#discussion_r2616026253
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix
> @@ -4,21 +4,35 @@
> [...]
> +    .${buildPlatform.system};
> +
> +  sources = (import ./sources.nix).${arch}.linux.gcc;
>    inherit (sources) libtcc1_SOURCES libc_gnu_SOURCES;
>  
> +  ldexpl = fetchurl {
> +    url = "https://gitlab.com/janneke/mes/-/raw/c837abed8edb341d4e56913729fbe9803b4de47c/lib/math/ldexpl.c";
> +    sha256 = "sha256-3QoFZZIqVmlMUosEqOdYIMEHzYgQ7GJ7Hz0Bf/1iIig=";

```suggestion
    hash = "sha256-3QoFZZIqVmlMUosEqOdYIMEHzYgQ7GJ7Hz0Bf/1iIig=";
```
