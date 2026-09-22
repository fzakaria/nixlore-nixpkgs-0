From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tp_smapi-0.45-7.2.6
Date: Tue, 22 Sep 2026 11:22:19 +0000
Message-ID: <565795.c5775542610@nixpkgs.nixlore.dev>
In-Reply-To: <565795@nixpkgs.nixlore.dev>
References: <565795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565795#issuecomment-5775542610
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the issue is caused by the `tp_smapi` package using a kernel-internal function `strncpy` that has been removed in v7.2

Linux v7.2 has been released on 2026-08-16, and the build of this package in the `linux_latest` set failed the very next day.

Note that the last time this package (`tp_smapi`) in nixpkgs has been updated was a year ago in [8890d3b10bfe37f584436f219fa2310b83203e77](https://github.com/NixOS/nixpkgs/commit/8890d3b10bfe37f584436f219fa2310b83203e77)

Also note that this derivation fails in most of the various Linux forks, e.g., Zen, Xanmod, and in `linux_latest` and  `linux_7_2`.

- https://hydra.nixos.org/build/342430160
- https://hydra.nixos.org/eval/1829382?filter=tp_smapi&compare=1829373&full=1#tabs-still-fail
- https://github.com/NixOS/nixpkgs/pull/439420
- https://github.com/torvalds/linux/commit/1a3746ccbb0a97bed3c06ccde6b880013b1dddc1
