From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: pre-seed QueueingSystemEnabled to prevent legacy mode
Date: Sat, 09 May 2026 19:17:40 +0000
Message-ID: <518449.rc3213764582@nixpkgs.nixlore.dev>
In-Reply-To: <518449.patch.b5882b17f9e8@nixpkgs.nixlore.dev>
References: <518449@nixpkgs.nixlore.dev> <518449.patch.b5882b17f9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518449#discussion_r3213764582
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qbittorrent.nix b/nixos/tests/qbittorrent.nix

This test only catches "did this specific seed write `false`?". It doesn't catch the bug class. If qBit 6.0 adds another entry to `changedDefaults[]`, this test will still pass even though every user with `serverConfig != { }` will see more silent legacy defaults injected. The point of @fsnkty's suggestion to add a test was to make these silent upstream changes loud.

A differential test catches the bug class directly: run two specialisations, one with an empty `serverConfig` and one with a non-empty `serverConfig` + the seed. Then wait for qBit's flush timer in both and compare. The two should be identical modulo what's explicitly been added.

The name should also be changed from `queueingDefault` to `legacyDefaultsBlocked` or similar.
