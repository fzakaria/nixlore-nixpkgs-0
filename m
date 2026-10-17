From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luarocks-packages-updater: reject invalid output and report failed updates
Date: Sat, 17 Oct 2026 17:04:38 +0000
Message-ID: <574856.rc4303626521@nixpkgs.nixlore.dev>
In-Reply-To: <574856.patch.ea46c03cfeb4@nixpkgs.nixlore.dev>
References: <574856@nixpkgs.nixlore.dev> <574856.patch.ea46c03cfeb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574856#discussion_r4303626521
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
> @@ -266,15 +278,14 @@ def generate_nix(self, results: list[tuple[LuaPlugin, str]], outfilename: str):
>              f.write(FOOTER)
>              f.flush()
>  
> +            subprocess.run(["nixfmt", f.name], check=True)

this could go out-of-sync with nixpkgs formatting. Would rather call treefmt and add nixpkgs' treefmt to wrapped PATH as is done in shell.nix:

`  inherit (import ./ci { inherit nixpkgs system; }) pkgs fmt;`
