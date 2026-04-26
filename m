From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-sitelen-pona: init at 1.1.0
Date: Sun, 26 Apr 2026 03:41:56 +0000
Message-ID: <513522.rc3142936897@nixpkgs.nixlore.dev>
In-Reply-To: <513522.patch.9c805854bcb7@nixpkgs.nixlore.dev>
References: <513522@nixpkgs.nixlore.dev> <513522.patch.9c805854bcb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513522#discussion_r3142936897
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix b/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    mkdir -p fcitx5/table
> +    for file in table_sources/*; do
> +      libime_tabledict "$file" "fcitx5/table/$(basename "$file" .txt).dict"
> +    done
> +  '';

needs running preBuild and postBuild hooks, like the installPhase below
