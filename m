From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitchrevived: init
Date: Wed, 19 Nov 2025 21:10:45 +0000
Message-ID: <463239.rc2543578182@nixpkgs.nixlore.dev>
In-Reply-To: <463239.patch.c2b83d456850@nixpkgs.nixlore.dev>
References: <463239@nixpkgs.nixlore.dev> <463239.patch.c2b83d456850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463239#discussion_r2543578182
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitchrevived/package.nix b/pkgs/by-name/ni/nitchrevived/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ nim ];
> +
> +  buildPhase = ''
> +    find src -type f -name '*.nim' -exec sed -i 's/exitcode/exitCode/g' {} +
> +    export HOME=$TMPDIR
> +    nim c --opt:size --hints:off --warnings:off -d:release src/nitchrevived.nim

Why not use `nimble`, which AFAIU is a proper build system for nim?
It's probably more future-proof to changes in the project.
