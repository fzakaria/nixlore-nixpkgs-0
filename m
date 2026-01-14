From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.56 -> 0.60
Date: Wed, 14 Jan 2026 12:16:36 +0000
Message-ID: <471062.rc2690206662@nixpkgs.nixlore.dev>
In-Reply-To: <471062.rc2684695828@nixpkgs.nixlore.dev>
References: <471062@nixpkgs.nixlore.dev> <471062.rc2684695828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471062#discussion_r2690206662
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

> can you test `https://github.com/gonsolo/nixpkgs/tree/yosys-slang`?
>
> ```
> gonsolo nixpkgs:./result/bin/yosys -p "help read_slang"
> gonsolo nixpkgs:./result/bin/yosys -p "help read_slang"
> 
>  /----------------------------------------------------------------------------\
>  |  yosys -- Yosys Open SYnthesis Suite                                       |
>  |  Copyright (C) 2012 - 2025  Claire Xenia Wolf <claire@yosyshq.com>         |
>  |  Distributed under an ISC-like license, type "license" to see terms        |
>  \----------------------------------------------------------------------------/
>  Yosys 0.60 (git sha1 5bafeb77dc71e054fa331ab9efa613e6fb0a1c49, g++ 15.2.0 -fPIC -O3)
> 
> -- Running command `help read_slang' --
> OVERVIEW: Slang-based SystemVerilog frontend
> 
> USAGE:  [options] files...
> 
> OPTIONS:
>   --std (1800-2017 | 1800-2023 | latest)              The version of the SystemVerilog language to use
>   -I,--include-directory,+incdir <dir-pattern>[,...]  Additional include search paths
>   --isystem <dir-pattern>[,...]                       Additional system include search paths
> ```
The `yosys-slang` on this branch does indeed work.
