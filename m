From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payloadsallthethings: 3.0 -> 4.2 (2025.1), render using mkdocs
Date: Tue, 05 Aug 2025 14:50:05 +0000
Message-ID: <431002.rc2254596038@nixpkgs.nixlore.dev>
In-Reply-To: <431002.rc2252830459@nixpkgs.nixlore.dev>
References: <431002@nixpkgs.nixlore.dev> <431002.rc2252830459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431002#discussion_r2254596038
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/payloadsallthethings/package.nix b/pkgs/by-name/pa/payloadsallthethings/package.nix
> @@ -2,32 +2,66 @@
> [...]
> +
> +  buildPhase = ''
> +    yq -yi '.docs_dir = "source"' mkdocs.yml
> +    mkdir overrides
> +    mv mkdocs.yml ..
> +    cd ..
> +    mkdocs build --theme material
> +  '';

I don't really understand the issue that mkdocs has with the overrides folder, setting the docs folder to . produces an invalid page, so I don't know how to improve it.
