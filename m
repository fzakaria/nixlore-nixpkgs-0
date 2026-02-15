From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxhash: rename from xxHash
Date: Sun, 15 Feb 2026 13:22:43 +0000
Message-ID: <489737.c3904439548@nixpkgs.nixlore.dev>
In-Reply-To: <489737@nixpkgs.nixlore.dev>
References: <489737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489737#issuecomment-3904439548
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, the cleanest way to do the haskell packages rename is to regenerate the Haskell package set using the proper script for that. This will leave behind a package with a `xxHash` input which isn't being picked up. This can the be pointed to the right one via an override in `configuration-nix.nix`. After the corresponding cabal2nix change lands in Nixpkgs, the set can be regenerated again and the override dropped. (An alternative is of course to put the cabal2nix-unstable update into the PR, but that has its own issues and can't be done for multiple packages in parallel.)
