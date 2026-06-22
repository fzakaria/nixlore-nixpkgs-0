From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release: stop building for `x86_64-darwin`
Date: Mon, 22 Jun 2026 23:48:46 +0000
Message-ID: <493096.rc3456138607@nixpkgs.nixlore.dev>
In-Reply-To: <493096.patch.45dd7d3fb24b@nixpkgs.nixlore.dev>
References: <493096@nixpkgs.nixlore.dev> <493096.patch.45dd7d3fb24b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493096#discussion_r3456138607
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -112,57 +108,15 @@ let
> [...]
>          pkgs.releaseTools.aggregate {
>            name = "nixpkgs-darwin-${jobs.tarball.version}";
>            meta.description = "Release-critical builds for the Nixpkgs darwin channel";
>            constituents = [
>              jobs.tarball
>              jobs.release-checks
>            ]
> -          ++ optionals supportDarwin.x86_64 [

Should these be changed to build for aarch64-darwin instead? If I’m understanding correctly, Darwin after this change would only block on cabal2nix, GHC, or Git failed to build?
