From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilihud: init at 0.7.1
Date: Wed, 16 Sep 2026 07:58:44 +0000
Message-ID: <558704.c5694054164@nixpkgs.nixlore.dev>
In-Reply-To: <558704@nixpkgs.nixlore.dev>
References: <558704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558704#issuecomment-5694054164
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed into a single commit and updated the PR title to `bilihud: init at 0.7.1`.

While re-testing the package I also found that `makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ... ]` is not valid — makeWrapper rejects the unexpanded shell array during `fixupPhase` — so the Qt wrapper args are now forwarded via `preFixup` (same pattern as other Python + Qt packages). The package builds and passes its `installCheckPhase` on aarch64-linux.
