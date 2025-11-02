From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/bot: allow maintainer merges after committer approval
Date: Sun, 02 Nov 2025 18:37:29 +0000
Message-ID: <451362.c3478174857@nixpkgs.nixlore.dev>
In-Reply-To: <451362@nixpkgs.nixlore.dev>
References: <451362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451362#issuecomment-3478174857
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as long as the approval was for the latest state of the PR. In general, pushes to the PR that result in a different SHA should invalidate previous approvals

While this was the case before already, I found the logic hard to understand. I added a commit before the main commit to refactor this a bit. I think it is now much clearer that everything compares to `pull_request.head.sha`, which is a single source of truth. This means approval and merge *need* to happen on the same commit.

@MattSturgeon could you have another look to confirm?
