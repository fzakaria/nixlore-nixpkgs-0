From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpi-imager: support aarch64-darwin
Date: Fri, 13 Mar 2026 23:00:13 +0000
Message-ID: <499700.rc2934128435@nixpkgs.nixlore.dev>
In-Reply-To: <499700.patch.49ed40ab0ed6@nixpkgs.nixlore.dev>
References: <499700@nixpkgs.nixlore.dev> <499700.patch.49ed40ab0ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499700#discussion_r2934128435
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
> @@ -127,7 +163,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +}
> +// lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{Applications,bin}
> +    cp -r rpi-imager.app $out/Applications/
> +

This adds a Darwin-specific `installPhase` that installs an `.app` bundle, but there’s no `passthru.tests` coverage ensuring the bundle is actually present. Consider adding a Darwin-only passthru test (e.g. via `testers.runCommand`) that asserts `$out/Applications/rpi-imager.app` exists (and optionally that `$out/bin/rpi-imager` is created), so regressions in the packaging/wrapping steps are caught automatically.
