From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Mon, 21 Jul 2025 20:23:25 +0000
Message-ID: <427071.rc2220230828@nixpkgs.nixlore.dev>
In-Reply-To: <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2220230828
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -0,0 +1,196 @@
> [...]
> +
> +      # Create wrapper to set proper paths
> +      mv $out/bin/pike8.0 $out/bin/.pike8.0-wrapped
> +      cat > $out/bin/pike8.0 << EOF
> +      #!/bin/sh
> +      export PIKE_MODULE_PATH="$out/lib/pike8.0/modules"
> +      exec "$out/bin/.pike8.0-wrapped" -m"$out/lib/pike8.0/master.pike" "\$@"
> +      EOF

Why not using `makeBinaryWrapper` ?
