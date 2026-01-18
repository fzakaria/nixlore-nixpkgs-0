From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.21.0
Date: Sun, 18 Jan 2026 12:19:38 +0000
Message-ID: <480523.rc2702368674@nixpkgs.nixlore.dev>
In-Reply-To: <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
References: <480523@nixpkgs.nixlore.dev> <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480523#discussion_r2702368674
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    # Install pre-built Go binaries
> +    tar -xzf ${binaries.${stdenvNoCC.hostPlatform.system}} -C $out/libexec/mole
> +
> +    # Create wrapper in bin
> +    mkdir -p $out/bin
> +    makeWrapper $out/libexec/mole/mole $out/bin/mole \
> +      --prefix PATH : "${

Why not just modify the script directly?
