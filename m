From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Thu, 26 Nov 2026 02:17:00 +0000
Message-ID: <587973.c7180645371@nixpkgs.nixlore.dev>
In-Reply-To: <587973@nixpkgs.nixlore.dev>
References: <587973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587973#issuecomment-7180645371
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto `master` (`e72a0b165`, opencode 2.4.1). The conflict was again the two `outputHash` lines, so both are recomputed for this change at 2.4.1:

- `x86_64-linux`: `sha256-6YbmA85jk5ag43cukmb+XNTEmxijyXZQ6SA8fFNa9Ks=`, `node_modules` narSize 4,387,748,112 → 2,662,690,680 B; `opencode` and `opencode-desktop` build, version check passes.
- `aarch64-darwin` (on a Mac): `sha256-mQv7N7CZvutyXspDj1pfQi2PDFb0Shq4veRDyr34orA=`, 4,962,823,536 → 2,089,647,408 B; `opencode` and `opencode-desktop` build, version check passes.

At 2.4.1 the unchanged derivation is over Hydra's limit on Linux too (4.09 GiB), not only on Darwin.

Both hashes and sizes match what @postlmc posted — thanks for computing them independently, it made the cross-check easy. The description now carries the 2.4.1 numbers and `Fixes #585600`.

(Disclosure per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this comment was produced with Claude Code (`claude-opus-5-5`); the builds behind it ran on the submitting machines.)
