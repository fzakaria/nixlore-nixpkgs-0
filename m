From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Thu, 25 Jun 2026 21:21:33 +0000
Message-ID: <532842.c4804268893@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4804268893
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although splitting up the derivation may indeed be worthwhile, by no means do you need to run loreserver to use lore. I just didn't make a NixOS module for the lore client because it does not need one. To install just the lore client, you can add lore to your `environment.systemPackages`, or add it to your nix profile using `nix profile add`. This will give you a copy of the `loreserver` binary since it is in the Rust workspace, but it won't have any other side effects like opening ports.

Splitting the derivation can go two ways:
1. We could split it so that there is a lore and loreserver derivation that build the workspace members separately. This will cost more time in Hydra, but decreases the disk space required to just have the client alone since it's only one binary.
2. If the Rust build infrastructure doesn't do it by default, the derivation can be set up with multiple outputs. So the `dev` output would get the shared objects for linking to, and the `bin` output would get the binaries, and so on.

However I would like to stress again that as this PR stands it does not require you to run or use loreserver to use the lore client. A separate lore client NixOS module could be added if there were valuable declarative configurations to make for it (like global configuration values, or system-wide tweaks to make it run better.)
