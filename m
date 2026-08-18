From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Tue, 18 Aug 2026 15:01:57 +0000
Message-ID: <506184.rc3805297340@nixpkgs.nixlore.dev>
In-Reply-To: <506184.patch.1b113c39dc84@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev> <506184.patch.1b113c39dc84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#discussion_r3805297340
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/hooks/beam-copy-source-to-sourceRoot-hook.sh b/pkgs/development/beam-modules/hooks/beam-copy-source-to-sourceRoot-hook.sh

Can we not have a conditional in `beamCopySourceHook` that checks for `erlangDeterministicBuilds` and sets this variable? Wouldn't that be equivalent to duplicating the hook for this one line? If we need to move it from patch to unpack, I suspect that's safe and desirable.
