From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: make work for bazel_8 and bazel_9
Date: Mon, 26 Oct 2026 20:31:18 +0000
Message-ID: <578925.c6426629414@nixpkgs.nixlore.dev>
In-Reply-To: <578925@nixpkgs.nixlore.dev>
References: <578925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578925#issuecomment-6426629414
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple quick notes
- https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ba/bazel_9/build-support has a bit of prior art for `vendor_dir` on `bazel_9`, it is different enough from `bazel_7` setup that I didn't have drafts to integrate it into old `buildBazelPackage` yet. It has extra tweaks, but maybe also lacks some of tweaks in this PR too, needs to be analyzed
- above atm is used for examples only afaik https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ba/bazel_9/examples.nix
- I'm not entirely happy with that setup yet - FODs are annoying to maintain (instead maybe something `src-deps.json`-like could be implemented but need fair bit of work) and for overly complex and hacky builds it needed more tweaks (https://github.com/NixOS/nixpkgs/compare/master...boltzmannrain:nixpkgs:wip-idea-oss-2026.1-via-bazel - unmerged draft for making idea-oss 2026 build via bazel), longer term maybe I'll have time to look into it more, for now time + slow nixpkgs process / small bazel team making not near term
- making `buildBazelPackage` support bazel 8+ one way or another, and more importantly unblocking upgrades for packages that need newer bazel is fairly important indeed. Whether it'd be unification of `bazel_9/build-support` and `buildBazelPackage`, dispatch from `buildBazelPackage` to `bazel_9/build-support` with minimal shape changes to packages, or having both for some time would be implementation details
- back to this PR, will try to look into differences between it and `bazel_9` thing
