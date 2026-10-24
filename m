From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/bot: replace "unmaintained" label with "no default reviewers"
Date: Sat, 24 Oct 2026 17:48:25 +0000
Message-ID: <567241.c6387518337@nixpkgs.nixlore.dev>
In-Reply-To: <567241@nixpkgs.nixlore.dev>
References: <567241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567241#issuecomment-6387518337
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the semantics of this label, it usually means that when i see a PR with both a `7.no default reviewers` and a `12.approvals: x` label then there is no need to wait for vetoes from potential package maintainers. A problem however is if the PR author is also the package maintainer: `7.no default reviewers` does not exclude the PR author.

This means that if a solo package maintainer posts a PR for their own package, and manage to attract a drive-by review, the PR only reads as `11.by: package-maintainer` and `12.approvals: 1`, but with no `7.no default reviewers` nor `12.approved-by: package-maintainer`. Even worse: the drive-by review will remove the `9.needs: reviewer` label which is the only current indicator of the package having only one maintainer.
