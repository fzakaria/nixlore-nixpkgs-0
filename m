From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanban-bash: init at 0-unstable-2025-09-16
Date: Sun, 27 Jul 2025 17:18:56 +0000
Message-ID: <428701.rc2234065994@nixpkgs.nixlore.dev>
In-Reply-To: <428701.patch.20f6ac96dcd5@nixpkgs.nixlore.dev>
References: <428701@nixpkgs.nixlore.dev> <428701.patch.20f6ac96dcd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428701#discussion_r2234065994
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanban-bash/package.nix b/pkgs/by-name/ka/kanban-bash/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +        ncurses # tput
> +        util-linux # column
> +        coreutils
> +      ]}
> +    runHook postBuild
> +  '';
> +  # from .travis.yml
> +  checkPhase = ''

checkPhase is executed between build and install, what you probably are looking for is installCheckPhase (and the rest of the args are named accordingly)
