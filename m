From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Mon, 26 Oct 2026 07:22:38 +0000
Message-ID: <574874.rc4374817346@nixpkgs.nixlore.dev>
In-Reply-To: <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4374817346
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -33,56 +39,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      pnpmInstallFlags = [
> -      # Increase number of fetch attempts to work around timeout issues on slow
> -      # networks: "TimeoutError: The operation was aborted due to timeout".
> -      #
> -      # If this still happens on your network, consider changing some of the
> -      # fetch setting and opening a pull request:
> -      # https://pnpm.io/settings#request-settings
> +      # Retry transient fetch timeouts on slow networks.

What is the reason behind removing the old comment?
