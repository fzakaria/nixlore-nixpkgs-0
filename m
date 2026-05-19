From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autopush-rs: init at 1.81.3
Date: Tue, 19 May 2026 21:04:38 +0000
Message-ID: <520214.rc3269612120@nixpkgs.nixlore.dev>
In-Reply-To: <520214.rc3269422552@nixpkgs.nixlore.dev>
References: <520214@nixpkgs.nixlore.dev> <520214.rc3269422552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520214#discussion_r3269612120
X-GitHub-Login: zimward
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

i decided against having it as an extra output on the main package but decided against that to make it easier to find for end-users as one needs it to generate the mandatory key. (also this is just the install phase for this python script, and i didn't know a better way of packaging a random script, though i am not well versed in the nixpkgs python ecosystem)
