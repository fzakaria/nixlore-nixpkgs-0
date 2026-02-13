From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Set pname and version for all packages exposed in `packages.json`
Date: Fri, 13 Feb 2026 22:11:56 +0000
Message-ID: <485742.c3899809802@nixpkgs.nixlore.dev>
In-Reply-To: <485742@nixpkgs.nixlore.dev>
References: <485742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485742#issuecomment-3899809802
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `lib.trivial.version` as a package version is basically saying `version = now;` and forcing a package rebuild, whenever `now` changes.

This is especially bad when `nixpgks` is used with flakes, where the `lib.trivial.version` changes with every commit.

Packages depending on `fixup-yarn-lock`, `nix-prefetch-git` and `prefetch-yarn-deps` since #487672 are affected by this for example.

Using a version string like `unstable` or `0-unstable` would probably be better. `unstable-<date>` and `0-unstable-<date>` are used by many packages as the version string already when no other information is available.
