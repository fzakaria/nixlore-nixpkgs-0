From: "Hi-Timofey" <Hi-Timofey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmedeus: init at 5.0.3
Date: Mon, 15 Jun 2026 07:42:37 +0000
Message-ID: <531663.rc3411764389@nixpkgs.nixlore.dev>
In-Reply-To: <531663.rc3409741034@nixpkgs.nixlore.dev>
References: <531663@nixpkgs.nixlore.dev> <531663.rc3409741034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531663#discussion_r3411764389
X-GitHub-Login: Hi-Timofey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmedeus/package.nix b/pkgs/by-name/os/osmedeus/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=main.CommitHash=${finalAttrs.src.rev}"
> +  ];
> +
> +  # Requires additional setup


As I understood while reading the docs and digging into sources, some tests require certain programs to be in `$PATH` (e.g. `uv`, `docker-compose`). Even `make test-unit` (which should only run fast unit tests without external dependencies) has failures. So either I have to exclude a lot of tests or disable them completely. I wasn't sure what the correct approach is from a nixpkgs perspective, so I was waiting for a comment. The comment in the package was probably somewhat misleading and I should have described the problem above from the start.
