From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: only install .app bundles on Darwin
Date: Sat, 14 Mar 2026 20:16:47 +0000
Message-ID: <499908.rc2935777025@nixpkgs.nixlore.dev>
In-Reply-To: <499908.patch.15a3604ec8df@nixpkgs.nixlore.dev>
References: <499908@nixpkgs.nixlore.dev> <499908.patch.15a3604ec8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499908#discussion_r2935777025
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/test-app.nix b/pkgs/by-name/ca/cargo-tauri/test-app.nix
> @@ -68,6 +82,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    runHook preInstallCheck
> +
> +    test -d "$out/Applications"
> +
> +    shopt -s nullglob
> +    appBundles=("$out"/Applications/*.app)
> +    nonAppEntries=("$out"/Applications/*)
> +    shopt -u nullglob

The `*` glob does not match dotfiles, so hidden entries in `$out/Applications` (e.g., `.DS_Store`-style files, if they ever appear) would not be detected by this check. Consider also checking hidden entries (e.g., temporarily enabling `dotglob`, or using a `find "$out/Applications" -mindepth 1 -maxdepth 1`-style enumeration) so the assertion truly covers “only `.app` entries”.
