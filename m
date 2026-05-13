From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pocket ID: OIDC refresh token flow bypasses authorization revocation, account disabling, and group restrictions
Date: Wed, 13 May 2026 10:01:01 +0000
Message-ID: <519706.c4439724070@nixpkgs.nixlore.dev>
In-Reply-To: <519706@nixpkgs.nixlore.dev>
References: <519706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519706#issuecomment-4439724070
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I see this correctly? Only the old version in 25.11 is affected? Should we backport an update?

Yes, unstable is not affected. We should find the patch that fixed the security issue and add it to 25.11. Since the current stable version has a lower major number (1.15.0), we shouldn't push a bump to v2 as it has some breaking changes.

The latest changes related to the function mentioned in the CVE is in https://github.com/pocket-id/pocket-id/commit/978ac87d and judging by the commit message, we need this patch.
