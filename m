From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.56 -> 0.60
Date: Tue, 13 Jan 2026 11:01:15 +0000
Message-ID: <471062.rc2685902804@nixpkgs.nixlore.dev>
In-Reply-To: <471062.rc2684695828@nixpkgs.nixlore.dev>
References: <471062@nixpkgs.nixlore.dev> <471062.rc2684695828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471062#discussion_r2685902804
X-GitHub-Login: gonsolo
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

Yosys's handling of plugins changed considerably since 0.56.
Can you test whether this patch works for you?
```
diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index c4e06f4131bc..6d66e9c9a63f 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -72,7 +72,7 @@ let
       nativeBuildInputs = [ makeWrapper ];
       postBuild = ''
         wrapProgram $out/bin/yosys \
-          --set NIX_YOSYS_PLUGIN_DIRS $out/share/yosys/plugins \
+          --prefix LD_LIBRARY_PATH : $out/share/yosys/plugins \
           ${module_flags}
       '';
       meta.mainProgram = "yosys";
```
