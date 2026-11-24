From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twisted: 26.4.0 -> 26.10.0
Date: Tue, 24 Nov 2026 16:16:43 +0000
Message-ID: <589582.c7137401944@nixpkgs.nixlore.dev>
In-Reply-To: <589582@nixpkgs.nixlore.dev>
References: <589582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589582#issuecomment-7137401944
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally on x86_64-linux, with the PR commit cherry-picked onto `nixpkgs-unstable` (619c39f6eac5):

- `python3Packages.twisted`: builds, tests pass
- `python3Packages.twisted.passthru.tests`: 10/12 pass
  - `matrix-synapse`: not tested (no KVM on my machine, the VMs time out under TCG)
  - `buildbot`: not tested (my Nix config lacks the `uid-range` system feature)
- `nixpkgs-review rev HEAD`: partial run, interrupted by an OOM on my machine (15 GB RAM). 110 rebuilt packages built, none failed; the rest of the ~4100 rebuilds were not built.
