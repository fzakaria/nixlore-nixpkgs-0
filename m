From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esphome: 2026.6.5 -> 2026.8.0
Date: Thu, 06 Aug 2026 11:29:43 +0000
Message-ID: <549709.r4874128412@nixpkgs.nixlore.dev>
In-Reply-To: <549709@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709#pullrequestreview-4874128412
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR. FYI, I also prepared an ESPHome 2026.7.x PR previously that was blocked by #535285, so back then I decided to not create a PR in order to reduce clutter. Your changes seem to be pretty much identical to mine with only a few differences, I'll add a few comments in a bit.

The blocker: The changes in this PR are not sufficient to allow a safe transition to ESPHome 2026.7 however, since our ESPHome NixOS module still depends on the old dashboard. We need to change the NixOS module to use the new device builder first, as we'd break the module entirely otherwise.
Since you already created the PR for 2026.7 now, I'd just keep that as is and add another separate PR for the required module changes asap.

>  It seems to me like our python package versions are leaking into esphome builds, which causes version constraint mismatches.

Not exactly sure what you mean here, but if I understand correctly it's a build issue somewhere? Then I'll try building the PR on my machine and see what happens.
