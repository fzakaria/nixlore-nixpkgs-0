From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsign: init at 0.7
Date: Sun, 27 Jul 2025 08:39:22 +0000
Message-ID: <428702.rc2233866859@nixpkgs.nixlore.dev>
In-Reply-To: <428702.rc2233849229@nixpkgs.nixlore.dev>
References: <428702@nixpkgs.nixlore.dev> <428702.rc2233849229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428702#discussion_r2233866859
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsign/package.nix b/pkgs/by-name/zs/zsign/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin/
> +    cp $TMPDIR/zsign $out/bin/
> +
> +    runHook postInstall
> +  '';

The makefile doesn't have an install target and compiles binaries directly to BINDIR. The OP did a good job of separating build and installation
