From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: only install .app bundles on Darwin
Date: Sat, 14 Mar 2026 20:16:47 +0000
Message-ID: <499908.rc2935777022@nixpkgs.nixlore.dev>
In-Reply-To: <499908.patch.15a3604ec8df@nixpkgs.nixlore.dev>
References: <499908@nixpkgs.nixlore.dev> <499908.patch.15a3604ec8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499908#discussion_r2935777022
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/hook.nix b/pkgs/by-name/ca/cargo-tauri/hook.nix
> @@ -48,8 +48,18 @@ makeSetupHook {
> [...]
> +          shopt -u nullglob
> +
> +          if [ "''${#appBundles[@]}" -eq 0 ]; then
> +            echo "cargo-tauri.hook: no .app bundles found in $targetDir/bundle/macos" >&2
> +            exit 1
> +          fi
> +
> +          mv "''${appBundles[@]}" "$out/Applications/"

`mv` should use `--` before the source list to avoid interpreting bundle names beginning with `-` as options. Suggestion: `mv -- "''${appBundles[@]}" "$out/Applications/"`.
