From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: add archiveReproducibilityWorkaround option
Date: Fri, 25 Jul 2025 17:57:39 +0000
Message-ID: <428377.r3056305901@nixpkgs.nixlore.dev>
In-Reply-To: <428377@nixpkgs.nixlore.dev>
References: <428377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428377#pullrequestreview-3056305901
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a good strategy to solve the export-subst problem.

Could you:
- factor out the processing logic into a separate script package with a test, and/or
- add a fetcher test like we have for fetchgit

https://github.com/NixOS/nixpkgs/blob/1f91f2e538e46cac4398eb16e79a1ee0f698caee/pkgs/test/default.nix#L133

Those use https://nixos.org/manual/nixpkgs/unstable/#tester-invalidateFetcherByDrvHash to generate unique FODs per fetcher implementation "version". Otherwise you end up testing nothing at all after running it once.

Unfortunately, we don't have any for `fetchFromGitHub` yet. Yikes.
