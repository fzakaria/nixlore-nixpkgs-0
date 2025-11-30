From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pspy: init at 1.2.1
Date: Sun, 30 Nov 2025 08:03:24 +0000
Message-ID: <465624.rc2573498948@nixpkgs.nixlore.dev>
In-Reply-To: <465624.patch.073fdaefcad8@nixpkgs.nixlore.dev>
References: <465624@nixpkgs.nixlore.dev> <465624.patch.073fdaefcad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465624#discussion_r2573498948
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/pspy/package.nix b/pkgs/by-name/ps/pspy/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  # since dynamically linked binaries would refer to missing Nix store paths
> +  # when they are copied onto a target system
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    ldflags+=" -X main.commit=$(<.git_head)"
> +
> +    GOARCH=${arch._32} go build -ldflags "$ldflags" -o $out/bin/pspy32

$out should be written to in the installPhase
