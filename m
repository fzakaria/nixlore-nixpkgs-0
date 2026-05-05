From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Tue, 05 May 2026 16:33:58 +0000
Message-ID: <515744.rc3190066681@nixpkgs.nixlore.dev>
In-Reply-To: <515744.rc3187589043@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.rc3187589043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3190066681
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +        except:
> +            logging.error("Failed to create input directory")' \
> +        'for default_directory in (input_directory, custom_nodes_directory):
> +        if not os.path.exists(default_directory):
> +            try:
> +                os.makedirs(default_directory)
> +            except:
> +                logging.error(f"Failed to create {default_directory}")'

Done in a0ba005a191e0cdabbf409bde47d73c717b40fa4. I moved the large runtime-path substitutions into `pkgs/by-name/co/comfyui/use-writable-runtime-paths.patch`, leaving `package.nix` with a normal `patches = [ ./use-writable-runtime-paths.patch ];` entry.
