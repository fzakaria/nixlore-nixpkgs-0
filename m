From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ansel: fix compilation, remove libsoup_2_4 and make improvements
Date: Sun, 17 Aug 2025 21:53:01 +0000
Message-ID: <432089.rc2281033761@nixpkgs.nixlore.dev>
In-Reply-To: <432089.rc2280865485@nixpkgs.nixlore.dev>
References: <432089@nixpkgs.nixlore.dev> <432089.rc2280865485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432089#discussion_r2281033761
X-GitHub-Login: mBornand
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

After looking at it, it seems that `saxon-xslt` is the name that is used in debian, so changing it in `saxon` seems to be a good idea. Also this reduces code duplication between users.
