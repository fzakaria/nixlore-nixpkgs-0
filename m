From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autopush-rs: init at 1.81.3
Date: Tue, 19 May 2026 20:29:03 +0000
Message-ID: <520214.rc3269422552@nixpkgs.nixlore.dev>
In-Reply-To: <520214.patch.129bbf2f8ed5@nixpkgs.nixlore.dev>
References: <520214@nixpkgs.nixlore.dev> <520214.patch.129bbf2f8ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520214#discussion_r3269422552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autopush-rs/package.nix b/pkgs/by-name/au/autopush-rs/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +      dependencies = [ python3Packages.cryptography ];
> +
> +      installPhase = ''
> +        mkdir -p $out/bin
> +        echo "#!/usr/bin/env python3" |  \
> +        cat - $src/scripts/fernet_key.py > $out/bin/fernet_key
> +        chmod +x $out/bin/fernet_key
> +      '';

Why do we not make this part of the main package, possible as an extra output?
