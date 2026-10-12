From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: make compound licenses the default
Date: Mon, 12 Oct 2026 21:25:13 +0000
Message-ID: <568049.r5496115140@nixpkgs.nixlore.dev>
In-Reply-To: <568049@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049#pullrequestreview-5496115140
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you make the manual "treewide" explicitly note that it's just a few manually selected packages? The current commit message implies that it's something more. The explanation is also superflous.

Could you link the upstream spdx docs on the operators? It's fine to duplicate (especially with the Nix-specific implementation details) but they are the authoritative source.

Please make it explicit that the OR migration migrates only that operator in the commit title and does so for all cases of the `# or` pattern. I know this is nit-picky but treewide-commit messages will be visible in many places and should therefore be held to a higher standard.

The check-meta changes do not make sense; we don't want to mix properly declared composite licenses with legacy unspecific composite licenses. If we're going to handle that case, then it should be an error to mix.
