From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: only install .app bundles on Darwin
Date: Sat, 14 Mar 2026 21:09:41 +0000
Message-ID: <499908.rc2935831024@nixpkgs.nixlore.dev>
In-Reply-To: <499908.patch.15a3604ec8df@nixpkgs.nixlore.dev>
References: <499908@nixpkgs.nixlore.dev> <499908.patch.15a3604ec8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499908#discussion_r2935831024
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/test-app.nix b/pkgs/by-name/ca/cargo-tauri/test-app.nix
> @@ -18,10 +18,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      cat > examples/api/src-tauri/tauri.nix.conf.json <<'EOF'
> +      {
> +        "bundle": {
> +          "createUpdaterArtifacts": true
> +        }
> +      }
> +      EOF

Enabling `bundle.createUpdaterArtifacts = true` in the Tauri config may require a signing private key (several other Tauri packages in-tree explicitly set this to `false` to avoid that). If no key is available in the build sandbox, this can make the Darwin test derivation fail (or make builds depend on external secrets). Consider keeping updater artifacts disabled here and instead create a harmless extra file under `target/.../bundle/macos/` to validate the hook only installs `.app` bundles, or otherwise ensure a deterministic signing setup is provided for this test.
