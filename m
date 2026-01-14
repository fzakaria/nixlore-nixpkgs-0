From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.56 -> 0.60
Date: Wed, 14 Jan 2026 10:06:48 +0000
Message-ID: <471062.rc2689785167@nixpkgs.nixlore.dev>
In-Reply-To: <471062.rc2684695828@nixpkgs.nixlore.dev>
References: <471062@nixpkgs.nixlore.dev> <471062.rc2684695828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471062#discussion_r2689785167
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

> Works for me:
>
> ```
> gonsolo nixpkgs:g switch master
> Bereits auf 'master'
> Ihr Branch ist auf demselben Stand wie 'origin/master'.
> gonsolo nixpkgs:nix build .#yosys
> gonsolo nixpkgs:file result/bin/yosys
> result/bin/yosys: ELF 64-bit LSB pie executable, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped
> gonsolo nixpkgs:./result/bin/yosys
> 
>  /----------------------------------------------------------------------------\
>  |  yosys -- Yosys Open SYnthesis Suite                                       |
>  |  Copyright (C) 2012 - 2025  Claire Xenia Wolf <claire@yosyshq.com>         |
>  |  Distributed under an ISC-like license, type "license" to see terms        |
>  \----------------------------------------------------------------------------/
>  Yosys 0.60 (git sha1 5bafeb77dc71e054fa331ab9efa613e6fb0a1c49, g++ 15.2.0 -fPIC -O3)
> 
> yosys> exit
> 
> End of script. Logfile hash: da39a3ee5e, CPU: user 0.02s system 0.01s, MEM: 27.56 MB peak
> Yosys 0.60 (git sha1 5bafeb77dc71e054fa331ab9efa613e6fb0a1c49, g++ 15.2.0 -fPIC -O3)
> Time spent: 100% 0x id_gc (0 sec)
> ```
Have you loaded the plugin?
