From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.56 -> 0.60
Date: Wed, 14 Jan 2026 10:17:14 +0000
Message-ID: <471062.rc2689826567@nixpkgs.nixlore.dev>
In-Reply-To: <471062.rc2684695828@nixpkgs.nixlore.dev>
References: <471062@nixpkgs.nixlore.dev> <471062.rc2684695828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471062#discussion_r2689826567
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/plugin-search-dirs.patch b/pkgs/by-name/yo/yosys/plugin-search-dirs.patch
> @@ -1,45 +0,0 @@
> [...]
> --					if (new_path.find(".so") == std::string::npos)
> --						new_path.append(".so");
> -+				vector<string> all_dirs;
> -+				all_dirs.push_back(install_dir);
> -
> --					return new_path;
> --				}().c_str(), RTLD_LAZY|RTLD_LOCAL);
> -+				char* plugin_dirs = getenv("NIX_YOSYS_PLUGIN_DIRS");

```shell
nixpkgs on  master [!+?] 
❮ cat ./result/bin/yosys
#! /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash -e
LD_LIBRARY_PATH=${LD_LIBRARY_PATH:+':'$LD_LIBRARY_PATH':'}
LD_LIBRARY_PATH=${LD_LIBRARY_PATH/':''/nix/store/2vnc6yqgvz3533vq1c78x6q15m4xwx92-yosys-0.60/share/yosys/plugins'':'/':'}
LD_LIBRARY_PATH='/nix/store/2vnc6yqgvz3533vq1c78x6q15m4xwx92-yosys-0.60/share/yosys/plugins'$LD_LIBRARY_PATH
LD_LIBRARY_PATH=${LD_LIBRARY_PATH#':'}
LD_LIBRARY_PATH=${LD_LIBRARY_PATH%':'}
export LD_LIBRARY_PATH
exec -a "$0" "/nix/store/2vnc6yqgvz3533vq1c78x6q15m4xwx92-yosys-0.60/bin/.yosys-wrapped"  -m slang "$@" 
```
Can you `cat` your yosys? The yosys wrapper should wrap the `-m` option into it.

I'm using `withPlugins`:
https://github.com/NixOS/nixpkgs/blob/6a758e1182472360ea18946eb064fef36041d744/pkgs/by-name/yo/yosys/package.nix#L61-L81
