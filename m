From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symlinkJoin: support `__structuredAttrs`
Date: Thu, 16 Apr 2026 11:29:31 +0000
Message-ID: <510526.c4259693888@nixpkgs.nixlore.dev>
In-Reply-To: <510526@nixpkgs.nixlore.dev>
References: <510526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510526#issuecomment-4259693888
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're going to have a rebuild anyway: do you think `__structuredAttrs = true;` could be set on the derivation, obviating the need for the build-time check? That is where we are going anyway.

Currently, this is a fairly innocuous change. If we toggle `__structuredAttrs` on by default then there is a bigger risk of breaking reverse dependencies. E.g. `postBuild` scripts may be making assumptions about how list attributes are passed in.

I personally don't want to test that the 14'849 affected packages still build ok with `__structuredAttrs` enabled.

> obviating the need for the build-time check?

I personally feel like such core utils like `symlinkJoin` — that are used throughout nixpkgs and out-of-tree — should continue to support both modes, even if we are moving towards _top-level_ packages preferring `__structuredAttrs`.
