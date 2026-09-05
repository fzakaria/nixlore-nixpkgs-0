From: "ReStranger" <ReStranger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pi-coding-agent: build with bun
Date: Sat, 05 Sep 2026 13:05:58 +0000
Message-ID: <558575.rc3940709923@nixpkgs.nixlore.dev>
In-Reply-To: <558575.rc3939884333@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev> <558575.rc3939884333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575#discussion_r3940709923
X-GitHub-Login: ReStranger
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

Good point - I dropped the `2>/dev/null || true` in 3bb3c54889fe. These assets are expected outputs of a successful upstream build (`copy-assets` / `copy-binary-assets`), so if they ever disappear we should fail the derivation and re-check the packaging rather than silently producing a broken package. I also rebuilt `.#pi-coding-agent` locally after the change.

AI disclosure: PR description was partially drafted with pi-coding-agent (gpt-5.4), reviewed and edited by me before posting.
