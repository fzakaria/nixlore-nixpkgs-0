From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.12.0 -> 1.14.0
Date: Sun, 23 Nov 2025 21:31:47 +0000
Message-ID: <459569.c3568356151@nixpkgs.nixlore.dev>
In-Reply-To: <459569@nixpkgs.nixlore.dev>
References: <459569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459569#issuecomment-3568356151
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a little time to dig into these this weekend. No resolution yet, but for posterity:

- It looks like `Debug trap must only override variables that are prefixed with BATS_` (currently test 96) is failing due to the same problem documented in: https://github.com/NixOS/nixpkgs/pull/457703. 

    I'm a little short on spoons these days and not inclined to tilt at something that looks set to self-resolve in the near future.

- newly-added test case `don't choke on setup_suite errors` (currently test 338) seems to fail because bats appears to be ~porous to Nix setting `name` in the build environment. 

    I queried about this in https://github.com/bats-core/bats-core/pull/1125#issuecomment-3568346634. Not inclined to tilt at working around this until I hear back and better understand whether this'll be fixed upstream or points to a problem with how I've packaged it.

    Edit: fix for this in https://github.com/bats-core/bats-core/issues/1174 should be present in next release.
