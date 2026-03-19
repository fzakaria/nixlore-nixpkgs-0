From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.makeScope: allow overriding callPackage
Date: Thu, 19 Mar 2026 21:12:27 +0000
Message-ID: <500752.c4093325818@nixpkgs.nixlore.dev>
In-Reply-To: <500752@nixpkgs.nixlore.dev>
References: <500752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500752#issuecomment-4093325818
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a commit with three tests for the new behavior:

1. The default callPackage still works when the scope function doesn't override it.
2. The scope function can provide its own callPackage and it takes effect.
3. The overridden callPackage persists through overrideScope.

I also verified that test 2 fails with the old makeScope, as the right-hand `//` clobbers the override, so you just get the default `callPackage` back. Thanks @ShamrockLee for flagging the need for tests.
