From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pi-coding-agent: build with bun
Date: Sat, 05 Sep 2026 08:53:56 +0000
Message-ID: <558575.rc3940069585@nixpkgs.nixlore.dev>
In-Reply-To: <558575.rc3939884333@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev> <558575.rc3939884333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575#discussion_r3940069585
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
> @@ -98,6 +113,16 @@ buildNpmPackage (finalAttrs: {
> [...]
> +    install -Dm755 $TMPDIR/pi $out/bin/pi
> +
> +    # bun binary needs package.json next to PI_PACKAGE_DIR for VERSION
> +    mkdir -p $out/share/pi
> +    cp packages/coding-agent/package.json $out/share/pi/package.json
> +    cp -r packages/coding-agent/dist/modes/interactive/theme $out/share/pi/theme 2>/dev/null || true
> +    cp -r packages/coding-agent/dist/modes/interactive/assets $out/share/pi/assets 2>/dev/null || true
> +    cp -r packages/coding-agent/dist/core/export-html $out/share/pi/export-html 2>/dev/null || true

I think Nix can handle the former (would be killed by Linux), and for the latter, we should really fail the build and investigate again.
