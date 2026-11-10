From: "vaandefanel" <vaandefanel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsdist: 2.0.7 -> 2.0.10
Date: Tue, 10 Nov 2026 21:06:39 +0000
Message-ID: <566229.c6779270205@nixpkgs.nixlore.dev>
In-Reply-To: <566229@nixpkgs.nixlore.dev>
References: <566229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566229#issuecomment-6779270205
X-GitHub-Login: vaandefanel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be backported to release-26.05?

release-26.05 still ships dnsdist 2.0.7, which is affected by CVE-2026-52682
(PowerDNS Security Advisory 2026-11, CVSS 7.5: a malicious server can send a
crafted packet causing excessive memory/CPU use). The first fixed release on
the 2.0 branch is 2.0.8:
https://dnsdist.org/security-advisories/powerdns-advisory-for-dnsdist-2026-11.html

PowerDNS secpoll currently answers "3 Upgrade now" for 2.0.7 and "1 OK" for
2.0.10. 2.0.8 to 2.0.10 are patch releases on the 2.0 branch
(https://www.dnsdist.org/changelog.html), so the backport should be
straightforward.

cc @jojosch (maintainer) @pbsds (merged this PR)

Disclosure: drafted with Claude Code (Claude Opus 5.5); I checked the advisory
and the secpoll answers myself before posting.
