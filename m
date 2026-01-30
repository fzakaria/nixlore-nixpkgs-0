From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Fri, 30 Jan 2026 10:02:39 +0000
Message-ID: <458083.rc2745514584@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2745236041@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2745236041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2745514584
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,237 @@
> [...]
> +    #!/bin/sh
> +    exec "$out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh" "\$@"
> +    EOF
> +    chmod +x $out/bin/tuxguitar
> +  ''
> +  # Linux: Install traditional layout
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    TUXGUITAR_DIR=$(ls -d target/tuxguitar-* | head -n 1)

yes. actual path is 9.99-SNAPSHOT
