From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Sun, 01 Nov 2026 07:27:58 +0000
Message-ID: <574874.rc4434764082@nixpkgs.nixlore.dev>
In-Reply-To: <574874.rc4374817346@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.rc4374817346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4434764082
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

IMO, pointing users to resources is a good thing, that's why I'd have preferred we kept the link to the request settings at least.

> and there was an improvement for slow connections

> I think the problem isn’t that big of a deal anymore. If you’ve still encountered the problem since we switched, that’s another matter.

Cool. How about we remove the whole workaround and see, then?
