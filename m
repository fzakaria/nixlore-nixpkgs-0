From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal-update.yaml Warp-Terminal auto update and rebuild.
Date: Thu, 04 Sep 2025 12:31:45 +0000
Message-ID: <440135.r3185009521@nixpkgs.nixlore.dev>
In-Reply-To: <440135@nixpkgs.nixlore.dev>
References: <440135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440135#pullrequestreview-3185009521
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Interesting approach, but no, we don't want that for any of these reasons:
- We already have r-ryantm, the update bot, which handles auto-updates. If it doesn't do so for this package, you might need to add a `passthru.updateScript`.
- We don't *build* packages in GHA - we just don't have enough resources to do so. We have the update bot doing a nixpkgs-review, we have ofborg before merge and we have hydra after merge.
- We'd certainly not add a custom github workflow for every package - that doesn't scale to 100k packages.
