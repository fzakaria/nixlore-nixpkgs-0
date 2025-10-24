From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antec-flux-pro-display: init at 1.0
Date: Fri, 24 Oct 2025 00:12:02 +0000
Message-ID: <454768.rc2458069347@nixpkgs.nixlore.dev>
In-Reply-To: <454768.rc2455913488@nixpkgs.nixlore.dev>
References: <454768@nixpkgs.nixlore.dev> <454768.rc2455913488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454768#discussion_r2458069347
X-GitHub-Login: Kruziikrel13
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

How else would I resolve this then? Without the postPatch I find it just breaks and can't find the config. Should the package automatically symlink it's config to /etc/ anyways?
