From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.56 -> 0.60
Date: Tue, 13 Jan 2026 03:43:43 +0000
Message-ID: <471062.rc2684695828@nixpkgs.nixlore.dev>
In-Reply-To: <471062.patch.b35c185fd2ee@nixpkgs.nixlore.dev>
References: <471062@nixpkgs.nixlore.dev> <471062.patch.b35c185fd2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471062#discussion_r2684695828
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

I think this patch should be kept, it seems to be specifically configured for the Nix environment. After removing this patch, my [`withPlugins`](https://github.com/NixOS/nixpkgs/blob/1e23fd6c4e96759561853fd0fb41ee1a61b42a33/pkgs/by-name/yo/yosys/package.nix#L61) function no longer works.
