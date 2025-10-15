From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lomiri.*: Fix CMake 4 compat
Date: Wed, 15 Oct 2025 07:29:41 +0000
Message-ID: <450821.rc2431431832@nixpkgs.nixlore.dev>
In-Reply-To: <450821.rc2430190997@nixpkgs.nixlore.dev>
References: <450821@nixpkgs.nixlore.dev> <450821.rc2430190997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450821#discussion_r2431431832
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/qtmir/default.nix b/pkgs/desktops/lomiri/development/qtmir/default.nix
> @@ -37,51 +36,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  patches = [
> -    # Mir 2.15 compatibility patch
> -    # Remove when https://gitlab.com/ubports/development/core/qtmir/-/merge_requests/70 merged into branch
> -    (fetchpatch {
> -      name = "0001-qtmir-Update-for-Mir-2.15-removals.patch";
> -      url = "https://gitlab.com/ubports/development/core/qtmir/-/commit/ead5cacd4d69094ab956627f4dd94ecaff1fd69e.patch";
> -      hash = "sha256-hUUUnYwhNH3gm76J21M8gA5okaRd/Go03ZFJ4qn0JUo=";
> -    })

Not merged into the main branch, but cherry-picked into the branch we're using.

https://gitlab.com/ubports/development/core/qtmir/-/commit/7aab0ad0c6193a761e10ad1c4f65255417524d31

Organisation of stuff like this in QtMir is *reeeeeeally* messy rn, due to Ubuntu Touch using Mir 1.x while we & Debian need Mir 2.x. Will hopefully get cleaned up next year, if they can stick to their roadmap…
