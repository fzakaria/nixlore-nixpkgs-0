From: "mpilgrem" <mpilgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskell-updates] stack: patch for semaphore-compat >= 2.0
Date: Tue, 23 Jun 2026 16:52:53 +0000
Message-ID: <534567.c4781502731@nixpkgs.nixlore.dev>
In-Reply-To: <534567@nixpkgs.nixlore.dev>
References: <534567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534567#issuecomment-4781502731
X-GitHub-Login: mpilgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stack is not intended to be built against packages other than those specified by its `stack.yaml` file. See: https://hackage.haskell.org/package/stack. 

'Official' Stack 3.11.1 binaries are built against GHC 9.10.3 and (mostly) packages in Stackage LTS Haskell 24.43. (Unusually, because Stackage is not up to date with developments with `crypton-*`, there are a number of extra-deps at the moment.)

EDIT: My general approach is for the most recent 'official' Stack binaries to be built against the most recent Stackage LTS Haskell snapshot. As soon as Stackage adopts a version of GHC that depends on `semaphore-compat >= 2.0.0`, Stack will aim to support it. (However, I will need to understand what that will mean for users of earlier versions of GHC that support semaphore.)
