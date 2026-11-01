From: "Kasifrasi" <Kasifrasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Sun, 01 Nov 2026 01:19:22 +0000
Message-ID: <574874.rc4433978034@nixpkgs.nixlore.dev>
In-Reply-To: <574874.rc4374817346@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.rc4374817346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4433978034
X-GitHub-Login: Kasifrasi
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

We switched to pnpm_11 (11.27.0) in the meantime, and there was an improvement for slow connections: https://github.com/pnpm/pnpm/releases/tag/v11.27.0

_fetch-timeout now limits how long a request may make no progress. The timer restarts on every chunk that arrives. A large download over a slow connection is no longer aborted while data is still coming in. A connection that stops delivering data still fails after fetch-timeout: https://github.com/pnpm/pnpm/issues/14604._

I think the problem isn’t that big of a deal anymore. If you’ve still encountered the problem since we switched, that’s another matter.
