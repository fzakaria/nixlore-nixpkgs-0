From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Mon, 08 Sep 2025 19:40:28 +0000
Message-ID: <441204.c3267691291@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#issuecomment-3267691291
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant is,

> This does not look at reverse dependencies, so will very likely in changes to hackage-packages.nix, where some packages that are still left in the set are passed `null` for their removed dependencies*. I'd argue that this is not a problem per se: These packages were transitively broken before and would now fail to build because of _missing_ dependencies if anyone tried to resurrect them. As part of fixing these packages, the contributor would have to fix that dependency anyway, they'd now need to remove it from the exclusion list to do so.

What if you continue running the process so that those get moved to `excluded.yaml` too, until there are no such packages? i.e., simulating what would happen if you made the script look at reverse dependencies. How much more gets dropped?
