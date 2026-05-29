From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm_10: 10.34.0 -> 10.34.4
Date: Fri, 29 May 2026 16:15:09 +0000
Message-ID: <525381.c4577412437@nixpkgs.nixlore.dev>
In-Reply-To: <525381@nixpkgs.nixlore.dev>
References: <525381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525381#issuecomment-4577412437
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at `n8n`'s lockfile and the failing package without the integrity field was a tarball.

In pnpm 11.5.0:
> Fix the integrity field being dropped from the lockfile entry of a remote (non-registry) https-tarball dependency when an unrelated package is installed afterwards. URL/tarball resolvers do not return an integrity (it is only known after the tarball is downloaded), so when such a dependency was reused from the lockfile without being re-fetched, its integrity was lost. It is now carried over from the existing resolution. With pnpm's lockfile-integrity hardening, the missing integrity made subsequent --frozen-lockfile installs fail with ERR_PNPM_MISSING_TARBALL_INTEGRITY. https://github.com/pnpm/pnpm/issues/12001.

I hope this will be backported to pnpm 10.
