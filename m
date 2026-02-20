From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Fri, 20 Feb 2026 06:14:13 +0000
Message-ID: <490062.rc2831564161@nixpkgs.nixlore.dev>
In-Reply-To: <490062.patch.0f1dc709de61@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev> <490062.patch.0f1dc709de61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#discussion_r2831564161
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaction/plugins/default.nix b/pkgs/by-name/re/reaction/plugins/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +        };
> +      }
> +      // extra
> +    );
> +
> +  # capture all plugins except default.nix (this file)
> +  plugins = lib.removeAttrs (lib.packagesFromDirectoryRecursive {
> +    inherit callPackage;

some scope magic can be done here to pass `mkReactionPlugin` as a toplevel argument to plugins. but I am choosing not to do that.
