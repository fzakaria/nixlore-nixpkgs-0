From: "dehnert" <dehnert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: Build with the cryptography module
Date: Sun, 03 Aug 2025 06:15:37 +0000
Message-ID: <430533.c3147314197@nixpkgs.nixlore.dev>
In-Reply-To: <430533@nixpkgs.nixlore.dev>
References: <430533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430533#issuecomment-3147314197
X-GitHub-Login: dehnert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally, my instinct is backporting this, commit 518e88b25 (upgrade to .5), and probably commit bb1f8a724f (.6) to 25.05 would be reasonable. Without this change, Salt doesn't seem to work at all on 25.05. Salt 3007.4 (current 25.05) is known to have frequent timeouts[1], which is apparently fixed in 3007.5. Salt 3007.x is supposed to be a stable branch, so it seems to fit under the "✔️ Patch versions with fixes" criterion of [Changes acceptable for releases](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).

(I can submit a PR, but it should be a totally trivial backport, so I'm not sure me doing so helps at all.)

[1] https://github.com/saltstack/salt/issues/68079
