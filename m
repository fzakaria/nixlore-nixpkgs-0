From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.05] xen: 4.19.3-unstable-2025-07-09 -> 4.19.3
Date: Wed, 13 Aug 2025 08:13:12 +0000
Message-ID: <431344.c3182684850@nixpkgs.nixlore.dev>
In-Reply-To: <431344@nixpkgs.nixlore.dev>
References: <431344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431344#issuecomment-3182684850
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that sold me on the commit message idea, haha. So, here are the possible situations:
- PRs with one commit:
  - commit cherry-picked from `master`, no special commit message:
    - CI runs, checks commits, sets the `4.workflow: backport` label.
  - unique commit, no special commit message:
    - CI runs, fails, warns that the commit could not be found.
  - unique commit, special commit message.
    - CI runs, and sends a non-blocking message about the unique commits.
- PR with two commits:
  - two commits cherry-picked from `master`, no special commit message:
    - CI runs, checks commits, sets the `4.workflow: backport` label. 
  - one cherry-picked, one unique, special commit message:
    - CI runs, check commits, sets the `4.workflow: backport` label, and sends a non-blocking message about the unique commits.
  - two unique commits, special commit message:
    - CI runs, and sends a non-blocking message about the unique commits.
