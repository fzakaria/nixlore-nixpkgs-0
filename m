From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fish: 4.1.2 -> 4.2.0
Date: Thu, 13 Nov 2025 00:01:53 +0000
Message-ID: <460330.rc2520303434@nixpkgs.nixlore.dev>
In-Reply-To: <460330.patch.454d683fcaa7@nixpkgs.nixlore.dev>
References: <460330@nixpkgs.nixlore.dev> <460330.patch.454d683fcaa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460330#discussion_r2520303434
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix

Shouldn't most of these be moved to `postPatch` now that fish builds with embeded data/in standalone mode by default?

> The standalone build mode has been made the default. This means that the files in $CMAKE_INSTALL_PREFIX/share/fish will not be used anymore, except for HTML docs. As a result, future upgrades will no longer break running shells if one of fish’s internal helper functions has been changed in the updated version. For now, the data files are still installed redundantly, to prevent upgrades from breaking already-running shells. To reverse this change (which should not be necessary), patch out the embed-data feature from cmake/Rust.cmake. This option will be removed in future.
