From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Thu, 12 Sep 2024 01:21:42 +0000
Message-ID: <341215.rc1755948371@nixpkgs.nixlore.dev>
In-Reply-To: <341215.rc1755160867@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.rc1755160867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1755948371
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qubes-core-qubesdb/package.nix b/pkgs/by-name/qu/qubes-core-qubesdb/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-vPv74tBD7elYNqpgKLFKAanMH8D18OdDj0xhmw8aWwM=";
> +  };
> +
> +  buildPhase = ''
> +    make -C daemon $makeFlags
> +    make -C client $makeFlags
> +  '' + optionalString withPython "make -C python $makeFlags";

"make -C dir" means run "make" in "dir" directory, it is not the same as "make target".

This package can probably be split into multiple, with source roots "daemon"/"client"/"python"
