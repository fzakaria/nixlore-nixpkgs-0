From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ansel: fix compilation, remove libsoup_2_4 and make improvements
Date: Sun, 17 Aug 2025 12:43:52 +0000
Message-ID: <432089.rc2280865485@nixpkgs.nixlore.dev>
In-Reply-To: <432089.patch.ecb90c5bc809@nixpkgs.nixlore.dev>
References: <432089@nixpkgs.nixlore.dev> <432089.patch.ecb90c5bc809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432089#discussion_r2280865485
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
> @@ -61,9 +59,22 @@
> [...]
> +  # Create a wrapper for saxon to provide saxon-xslt command
> +  saxon-xslt = runCommand "saxon-xslt" { } ''
> +    mkdir -p $out/bin
> +    cat > $out/bin/saxon-xslt << 'EOF'
> +    #!/bin/sh
> +    exec ${saxon}/bin/saxon "$@"
> +    EOF
> +    chmod +x $out/bin/saxon-xslt

This could just create a symlink instead, right?

(I also wonder whether this might better be done in `saxon` directly, so that it just has this symlink available?)
