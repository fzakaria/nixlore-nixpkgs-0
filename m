From: "jimmidyson" <jimmidyson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: Build with go 1.25
Date: Mon, 18 Aug 2025 09:10:48 +0000
Message-ID: <433687.c3195828083@nixpkgs.nixlore.dev>
In-Reply-To: <433687@nixpkgs.nixlore.dev>
References: <433687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433687#issuecomment-3195828083
X-GitHub-Login: jimmidyson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000

> My main concern is, that go updates for golangci-lint require code changes (eg [golangci/golangci-lint@fca8610](https://github.com/golangci/golangci-lint/commit/fca8610ee8fe3bf0bc2e8b7be7c674dd26aaa289))

So risk is that new version of Go comes out, or at least pre-release, and `buildGoLatestModule` is updated to point to new Go version, causing build of golangci-lint to fail? I think the code changes are actually to make go 1.25 supported rather than make it dependent on go 1.25. AFAIK building golangci-lint with a later version of Go will not break anything, but just means that, until code changes are made to support the later version of Go, golangci-lint will not be able to lint projects at that later version. For projects using older version of Go then it should still work fine.
