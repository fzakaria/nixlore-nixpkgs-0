From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Tue, 17 Feb 2026 14:15:38 +0000
Message-ID: <490062.rc2817262146@nixpkgs.nixlore.dev>
In-Reply-To: <490062.patch.0f1dc709de61@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev> <490062.patch.0f1dc709de61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#discussion_r2817262146
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaction/plugins/default.nix b/pkgs/by-name/re/reaction/plugins/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    name: type: type == "regular" && name != "default.nix" && lib.hasSuffix ".nix" name
> +  ) (builtins.readDir ./.);
> +  plugins = lib.mapAttrs' (
> +    name: _:
> +    lib.nameValuePair (lib.removeSuffix ".nix" name) (
> +      callPackage (./. + "/${name}") { inherit mkReactionPlugin; }
> +    )
> +  ) files;

We could also use [`packagesFromDirectoryRecursive`](https://noogle.dev/f/lib/packagesFromDirectoryRecursive), then we could easily switch to using directories if we need to.
