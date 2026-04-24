From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Fri, 24 Apr 2026 17:42:08 +0000
Message-ID: <506089.c4315165145@nixpkgs.nixlore.dev>
In-Reply-To: <506089@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#issuecomment-4315165145
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that https://github.com/NixOS/nixpkgs/pull/507728 is merged, this PR needed more than just conflict resolution

That PR changed how the non-stable Linux Discord packages are fetched/staged: PTB/Canary/Development now use Discord's distro/module packaging, and `discord_krisp` may come from `source.modules.discord_krisp` instead of a separate `*-krisp` entry in `sources.json`.

I updated this PR to support both worlds: legacy Krisp zips and distro module Krisp sources. For distro modules, Krisp can be a brotli-compressed tar module, so the patching path handles that too. When `withKrisp` is enabled we stage the other distro modules normally, but leave `discord_krisp` to the runtime deploy helper so the patched module is the one Discord sees

For the relevant changes please look at: https://github.com/NixOS/nixpkgs/commit/1c52ef9f048ca5bb54da8f9d047f2e2a88c820df (I squashed it out because I wanted it to purely serves as a clean diff)
