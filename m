From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.56 -> 0.60
Date: Wed, 14 Jan 2026 08:51:45 +0000
Message-ID: <471062.rc2689528154@nixpkgs.nixlore.dev>
In-Reply-To: <471062.rc2684695828@nixpkgs.nixlore.dev>
References: <471062@nixpkgs.nixlore.dev> <471062.rc2684695828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471062#discussion_r2689528154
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

It seems that there are some issues:
```shell
nixpkgs on  master [!+?] took 5s 
❯ ./result/bin/yosys

 /----------------------------------------------------------------------------\
 |  yosys -- Yosys Open SYnthesis Suite                                       |
 |  Copyright (C) 2012 - 2025  Claire Xenia Wolf <claire@yosyshq.com>         |
 |  Distributed under an ISC-like license, type "license" to see terms        |
 \----------------------------------------------------------------------------/
 Yosys 0.60 (git sha1 5bafeb77dc71e054fa331ab9efa613e6fb0a1c49, g++ 15.2.0 -fPIC -O3)
ERROR: Can't load module `./slang': /nix/store/hj310dlrbbldh09rg27lr0wvsvw0z1db-yosys-0.60/bin/../share/yosys/plugins/slang.so: cannot open shared object file: No such file or directory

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

nixpkgs on  master [!+?] 
❯ ls /nix/store/2vnc6yqgvz3533vq1c78x6q15m4xwx92-yosys-0.60/share/yosys/plugins/
slang.so
```
