From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 14:16:56 +0000
Message-ID: <433057.c3179546084@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3179546084
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. My personal feeling is that this is orthogonal to communication around “reactive support”, because “not having an eval semantics corner case change that was introduced in 2.19 and unintentionally reverted in 2.22 and we didn’t notice until someone opened a bug” isn’t really a “feature” we’d declare. I think that what we’re currently saying is that we do *want* to fully support everything that is compatible with Nix 2.18 or later versions, which I believe is the correct stance for us to have at this point (while also thinking that it will make sense to lock down that support window further as we figure out how migration will work and how we expect the ecosystem to involve). The fact that we have the strongest *validation* of that support for 2.29 (of all versions!) is another matter.

In an ideal world we’d have a 1:1 match between things we want to fully support and what we check automatically, down to a full independent Lix‐based Hydra. (Would be great for checking reproducible builds!) But in the meantime I don’t think that changes in declared expectations could close the gap between our declared expectations and our verified expectations.

I do agree that the good outcome looks like having a valuable feature not present in 2.18 that has agreed semantics between Nix and Lix (and Snix/Tvix?), a robust feature detection story, and no feature flag gating, that we then decide to adopt in Nixpkgs, while having a sensible story around how long we want that to be the case before adopting it, how we expect updates from older versions to work, and so on. And then, indeed, we no longer support 2.18. At that point, however, I wonder if we still explicitly check for 2.18 at all? We would have a feature detection mechanism and no version that declares itself to be older than 2.18 would declare support for that feature, so the 2.18 check would be redundant.
