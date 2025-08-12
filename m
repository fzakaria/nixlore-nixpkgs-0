From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 13:47:29 +0000
Message-ID: <433057.c3179422872@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3179422872
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I’d at least merge a PR that fixes an eval issue on Nix 2.18, currently. Supporting upgrades from 23.11 seems like a good thing – you could have a machine that’s in support in June 2024, put it in storage for a year, and then pick it back up now and want to upgrade to unstable. It’s not the end of the world to be expected to go through an intermediate Nix but I also think it’s not unreasonable to expect it to still work.

Note that we *always* have incomplete coverage for everything but the versions running on Hydra, because eval is only a small part of the puzzle, and even a vanilla NixOS system requires running builds. And we also don’t have full eval coverage for Lix now, either, even if there are fewer obstacles to fixing that than with 2.18. So while the things we can test automatically will always have more first‐class support than things we don’t, I think some level of second‐tier “supported, but in a reactive way” is somewhat inevitable given the number of different configurations you can use Nixpkgs with. (Example: Case‐sensitive stores on macOS – which should become the default once the preparatory work to enable that is done, but there will certainly be a time period where both configurations coexist.)
