From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt.withConfig: prevent an empty path segment in PATH when `config.runtimeInputs` is empty
Date: Tue, 28 Jul 2026 15:18:32 +0000
Message-ID: <545570.c5106046831@nixpkgs.nixlore.dev>
In-Reply-To: <545570@nixpkgs.nixlore.dev>
References: <545570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545570#issuecomment-5106046831
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense for makeWrapper (and makeBinaryWrapper)'s --prefix and --suffix to skip empty segments, or is there a valid use case?
> It seems a bit onerous to have to check this in every usage of makeWrapper, especially if it is a security issue.

Yes, I agree. I plan to make `makeBinaryWrapper` throw on such case so we can spot the packages with the issue but that's a change that needs to go through `staging` I would like to reduce breakages and fix early the package that can be fixed (not that many were impacted in nixpkgs from what I was able to find).

> Could you please link to an issue or maybe a comment outlining the problem that this PR is trying to solve? Thanks.

At the moment motivation is in a not yet released GitHub Security Advisory but we already encountered similar issue in the past: https://github.com/NixOS/nixpkgs/issues/76802
