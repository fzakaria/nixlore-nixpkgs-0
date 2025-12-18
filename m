From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.5 -> 0.2.11
Date: Thu, 18 Dec 2025 00:16:55 +0000
Message-ID: <471733.rc2629035283@nixpkgs.nixlore.dev>
In-Reply-To: <471733.patch.4de09851e651@nixpkgs.nixlore.dev>
References: <471733@nixpkgs.nixlore.dev> <471733.patch.4de09851e651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471733#discussion_r2629035283
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
> @@ -68,6 +69,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      tauriBuildFlags+=(
>        "--config"
>        "$tauriConfPath"
> +      # Skips the version mismatch check (and accepts the consequences)
> +      # ref: https://github.com/atuinsh/desktop/issues/313
> +      "--ignore-version-mismatches"

Assuming this program has a `--version` CLI flag, we could get some additional confidence by using [versionCheckHook](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook), which is a good sanity check that a program runs and prints the expected version. It doesn't help us test the GUI works, of course.

Feel free to ping me in review if you decide to add it.
