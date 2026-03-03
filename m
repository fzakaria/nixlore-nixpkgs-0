From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: build from source
Date: Tue, 03 Mar 2026 10:03:05 +0000
Message-ID: <490383.rc2877320075@nixpkgs.nixlore.dev>
In-Reply-To: <490383.patch.9579bf739971@nixpkgs.nixlore.dev>
References: <490383@nixpkgs.nixlore.dev> <490383.patch.9579bf739971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490383#discussion_r2877320075
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -1,49 +1,150 @@
> [...]
> +  # https://github.com/msojocs/bilibili-linux/tree/master/tools
> +  # We mirror the logic from setup-bilibili + update-bilibili + fix-other.sh + extension.sh
> +  # here instead of invoking them directly.
> +  # Reason: those scripts call `wget` at build time
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    export HOME="$TMPDIR"

`writableTmpDirAsHomeHook`?
