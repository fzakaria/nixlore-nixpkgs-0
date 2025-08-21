From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel: bazel_6 -> bazel_7; bazel_6: drop
Date: Thu, 21 Aug 2025 17:56:28 +0000
Message-ID: <435096.c3211571296@nixpkgs.nixlore.dev>
In-Reply-To: <435096@nixpkgs.nixlore.dev>
References: <435096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435096#issuecomment-3211571296
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bazel 6 is still supported up to December 2025 (https://bazel.build/release), so should be good for 25.11. After that, it is deprecated, but that doesn't mean that it isn't still useful. There will be plenty of projects that might want to use bazel 6 as bazel 7 can be a breaking change for them and they might only start switching after the deadline.

We support Nixpkgs releases for 7 months; removing software versions that will go EOL during the release window and not receive security support for its lifetime is [standard procedure](https://nixos.github.io/release-wiki/Feature-Freeze-Announcement.html#pre-release-cleanup). Bazel 6 will be going EOL basically as soon as 25.11 releases. Bazel 5 has been out of security support for more than 25.05’s entire lifespan, which is really quite bad (and why it is being dropped in https://github.com/NixOS/nixpkgs/pull/434827).

Note that Bazel 6’s current maintenance state already [only receives critical security fixes](https://bazel.build/release#support-stages).

> In my personal projects (such as bant) I am using bazel and often explicitly choose bazel 6 to be able to test compatibility and not accidentally pick up too new bazel features, so I'd be bummed if I can't do that on my regularly updated NixOS.

It’ll still be possible to use Bazel 6 from an older Nixpkgs release, with all the attendant security implications. The alternative would be to mark it as `knownVulnerabilities` (which would mean it is no longer built on Hydra), but that’s generally not how we handle EOL versions of packages with supported versions when nearing a new stable release. (Old versions of packages also cause maintenance burden by requiring maintenance of old versions of their dependencies – in this case Bazel 5 and Bazel 6 also pull in EOL versions of compilers that are being removed for 25.11, although the fix I am applying to Bazel 7 in https://github.com/NixOS/nixpkgs/pull/435110 would work for Bazel 6.)
