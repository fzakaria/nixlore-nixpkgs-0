From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphone: fix sdk hash
Date: Mon, 15 Dec 2025 20:51:22 +0000
Message-ID: <470785.c3657559489@nixpkgs.nixlore.dev>
In-Reply-To: <470785@nixpkgs.nixlore.dev>
References: <470785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470785#issuecomment-3657559489
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so you probably checked the box (see https://github.com/NixOS/nixpkgs/issues/424273 for screenshots) because of ofborg. You don't need to do that, ofborg does not play into the mergeability. By checking the box you bypassed the merge queue, however - and that means that treefmt and eval etc. will not run against the merged result again and can potentially result in CI failure after merge. Also it means that this PR bypasses all other PRs, which then need to re-run the whole queue. In general, you only need to check this box *very* rarely, if ever. Certainly not for ofborg. See the above mentioned issue for more details.
