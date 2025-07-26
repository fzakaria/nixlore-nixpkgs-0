From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sat, 26 Jul 2025 16:00:45 +0000
Message-ID: <426401.c3122092396@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3122092396
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that modifications to snappy would trigger massive rebuilds, I believe the fix for Ceph should be implemented in two phases:

**Phase 1**: First, fix the Ceph build issue, whether by using Arrow 20 or Arrow 19. This approach would not trigger many rebuilds, allowing it to be merged directly into master. This would resolve the samba4Full build failure and restore cache availability for Samba users who don't use Ceph.

**Phase 2**: Then, make Ceph fully functional. Merge the snappy fix into staging, where Ceph will only work properly after a complete staging cycle. However, Samba users who don't use Ceph won't have to wait for this longer process.

This phased approach ensures that we can quickly restore functionality for the broader user base while properly addressing the underlying issue through the staging process.
