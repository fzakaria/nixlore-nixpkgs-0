From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: remove by-name overrides (part 4)
Date: Mon, 26 Jan 2026 22:10:56 +0000
Message-ID: <483859.c3801997135@nixpkgs.nixlore.dev>
In-Reply-To: <483859@nixpkgs.nixlore.dev>
References: <483859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483859#issuecomment-3801997135
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `pkgs/by-name/od/odin/package.nix` before this PR's change, the value of the "llvmPackages" argument passed in is actually that of the package `llvmPackages_18`.

The thing we are trying to eliminate is everything of the form `foo = callPackage ../by-name/fo/foo { ... }` in `all-packages.nix`, for the reason above. 

Note that e.g. `foo_1_0 = ...` is fine (as long as there is no package in `by-name` called `foo_1_0`). The problem is the override with the same name.
