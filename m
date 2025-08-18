From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ansel: fix compilation, remove libsoup_2_4 and make improvements
Date: Mon, 18 Aug 2025 10:18:38 +0000
Message-ID: <432089.rc2281968557@nixpkgs.nixlore.dev>
In-Reply-To: <432089.rc2280865485@nixpkgs.nixlore.dev>
References: <432089@nixpkgs.nixlore.dev> <432089.rc2280865485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432089#discussion_r2281968557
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

Please move the commit to add the `saxon-xslt` symlink up first, so that we don't temporarily introduce the `runCommand` thing for `ansel`, but instead can immediately fix it the right way.
