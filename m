From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFrom{GitHub, Codeberg, Gitea}: allow overriding function name
Date: Sun, 07 Jun 2026 19:27:22 +0000
Message-ID: <487838.c4643763336@nixpkgs.nixlore.dev>
In-Reply-To: <487838@nixpkgs.nixlore.dev>
References: <487838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487838#issuecomment-4643763336
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After yet another review, now I think it would make more sense to rename the current `fetchFromGitHub` directly to `fetchFromGitProvider`; the latter uses `domain` instead of `githubBase` and accept `functionName` or one of its alternatives. All the other builders (including `fetchFromGitLab`) will be a thin wrapper around `fetchFromGitProvider`.

(`fetchFromGitLab`'s migration can deferred to a subsequent PR to speed up the review of this one.)

My PR #462034 is an implementation refactoring suffering from performance overhead and is not an option here.

Update:

Let's decide on the argument name first. I can open another PR to propose moving `fetchFromGitHub` -> `fetchFromGitProvider` later.
