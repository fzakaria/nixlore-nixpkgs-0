From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: update lens database
Date: Sun, 24 May 2026 10:57:27 +0000
Message-ID: <523491.rc3294301971@nixpkgs.nixlore.dev>
In-Reply-To: <523491.patch.f652ee501960@nixpkgs.nixlore.dev>
References: <523491@nixpkgs.nixlore.dev> <523491.patch.f652ee501960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523491#discussion_r3294301971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lensfun/package.nix b/pkgs/by-name/le/lensfun/package.nix
> @@ -1,28 +1,56 @@
> [...]
> +          python3Packages.lxml
> +          git
> +        ];
> +
> +        # generates versioned tarballs of lens data and a timestamp file
> +        buildPhase = ''
> +          python3 tools/update_database/generate_db.py --input data/db --output $out
> +          git log -1 --format=%at > $out/timestamp.txt

Should be in postFetch
