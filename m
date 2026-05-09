From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llama-cpp: upstream and nixpkgs repo inconsistencies
Date: Sat, 09 May 2026 14:22:18 +0000
Message-ID: <518404.c4412735935@nixpkgs.nixlore.dev>
In-Reply-To: <518404@nixpkgs.nixlore.dev>
References: <518404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518404#issuecomment-4412735935
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if we could just pull the upstream flake or other nix files and just use nixpkgs to wrap them? This way we can simply update upstream and this repo will be stripped down a bit to be just a wrapper to call upstream?

That is not an option. There have been discussions of pulling in various flakes as dependencies for Nixpkgs, but the general consensus is that Nixpkgs must not depend on externally hosted `.nix` files to evaluate. Importing `llama-cpp`'s flake through the input system would mean that every single system that pulls in Nixpkgs will also pull `llama-cpp`. Fetching it separately without the inputs system would be IFD.

That's to say nothing of the major security and maintainability issues with breaking up the monorepo like this.
