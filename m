From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payloadsallthethings: 3.0 -> 4.2 (2025.1), render using mkdocs
Date: Wed, 06 Aug 2025 20:05:27 +0000
Message-ID: <431002.rc2258165477@nixpkgs.nixlore.dev>
In-Reply-To: <431002.rc2252830459@nixpkgs.nixlore.dev>
References: <431002@nixpkgs.nixlore.dev> <431002.rc2252830459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431002#discussion_r2258165477
X-GitHub-Login: SuperSandro2000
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

Okay, maybe upstream is doing something weird. Was just an idea.
