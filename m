From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Fri, 12 Jun 2026 15:35:06 +0000
Message-ID: <506184.r4487006496@nixpkgs.nixlore.dev>
In-Reply-To: <506184@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#pullrequestreview-4487006496
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would like to see us change sourceRoot only in the case of non-deterministicBuilds. mix doesn't necessarily keep the source directory clean of artifacts, especially when working with native code.

I expect `src` to be a clean copy of the source itself, without any build artifacts that mix may create, so I'd also consider it more correct for non-deterministicBuilds to delete and re-copy the original `src` after building is done. This would provide the same clean slate as the deterministicBuilds scenario. This is less of a blocker for me, but from what I've seen you probably don't want the artifacts mix leaves around.
