From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antec-flux-pro-display: init at 1.0
Date: Thu, 23 Oct 2025 16:28:13 +0000
Message-ID: <454768.rc2455913488@nixpkgs.nixlore.dev>
In-Reply-To: <454768.patch.447af150ede7@nixpkgs.nixlore.dev>
References: <454768@nixpkgs.nixlore.dev> <454768.patch.447af150ede7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454768#discussion_r2455913488
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antec-flux-pro/package.nix b/pkgs/by-name/an/antec-flux-pro/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  };
> +
> +  # Replace hardcoded config path with path to nix store
> +  postPatch = ''
> +    substituteInPlace src/main.rs \
> +      --replace "PathBuf::from(\"/etc/antec-flux-pro-display\");" \
> +      "PathBuf::from(\"$out/etc/antec-flux-pro-display\");"
> +  '';

I think it would be better to just let it find its config file in `/etc` and not have to rebuild the package any time you change the config. This also makes it possible to pull the built package from cache.
