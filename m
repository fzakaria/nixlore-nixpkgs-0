From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-functional-tests` fails to build if Git has `withBreakingChanges = true`
Date: Fri, 09 Oct 2026 16:41:44 +0000
Message-ID: <571765.c6085180260@nixpkgs.nixlore.dev>
In-Reply-To: <571765@nixpkgs.nixlore.dev>
References: <571765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571765#issuecomment-6085180260
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are just new tests. Either way we won't be able to do anything before libgit2 2.0 in terms of sha256 support:

> error: opening Git repository "/build/nix-test/main/fetchGitShallow/shallow-clone": unsupported extension name extensions.refstorage (libgit2 error code = 6)

I have previously added compat for building with the release candidate but upstream hasn't moved much in the last couple of months https://github.com/NixOS/nix/pull/16349.
