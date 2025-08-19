From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] automatic-ripping-machine: init at 2.17.4
Date: Tue, 19 Aug 2025 11:48:39 +0000
Message-ID: <427952.rc2284996638@nixpkgs.nixlore.dev>
In-Reply-To: <427952.patch.ae9e4919d3d4@nixpkgs.nixlore.dev>
References: <427952@nixpkgs.nixlore.dev> <427952.patch.ae9e4919d3d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427952#discussion_r2284996638
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/automatic-ripping-machine/package.nix b/pkgs/by-name/au/automatic-ripping-machine/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner  = "automatic-ripping-machine";
> +    repo   = "automatic-ripping-machine";
> +    tag    = "${finalAttrs.version}";
> +    sha256 = "sha256-1EoRiNQUvV/PdI77n+vkE0tSHUP6NtidpCcfdwI2tCc=";
> +  };
> +
> +  # No compilation needed; just copy the source files
> +  buildPhase = "true";

```suggestion
```

Normally you'd use `dontBuild = true;` - see https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-dontBuild

Since we want switch over to using the python build you would want to remove this line entirely.
