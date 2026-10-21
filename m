From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Wed, 21 Oct 2026 16:04:27 +0000
Message-ID: <576868.c6320502005@nixpkgs.nixlore.dev>
In-Reply-To: <576868@nixpkgs.nixlore.dev>
References: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868#issuecomment-6320502005
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux jobs in the last `nixpkgs-review` run failed in a dependency, not in siyuan:
`electron-unwrapped-44.9.1` does not build on master at the moment (NixOS/nixpkgs#576736,
reproducible on Hydra; #576806 and #576479 are open to fix it). The failure is GN aborting with
`Duplicate build argument declaration` inside electron's own tree, plus one of the nixpkgs
electron patches no longer matching its source.

aarch64-darwin built fine, and the fork's CI builds siyuan on x86_64-linux against
nixos-unstable, where the electron in use still builds. I will re-run `nixpkgs-review` once the
electron fix lands and update the platform boxes then — the Linux ones are unticked until that
run confirms them.

Prepared with CodeBuddy Code 2.171.0 (model auto/hy4-preview); reviewed before posting.
