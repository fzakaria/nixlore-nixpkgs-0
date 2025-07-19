From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytestCheckHook: reduce parentheses for -m and -k options
Date: Sat, 19 Jul 2025 13:16:10 +0000
Message-ID: <426649.c3092346832@nixpkgs.nixlore.dev>
In-Reply-To: <426649@nixpkgs.nixlore.dev>
References: <426649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426649#issuecomment-3092346832
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example, what would happen if we do `(( a ) or ( b )) and not ( c ) and not ( d )`? Maybe padding with spaces already works around the problem, but just an idea, didn't test.

This doesn't work, but more experiments show that `(a)` alone might not be a problem.. looks like it's the combination of `not (a)`. It looks like `not` does not support sub-expressions.

So maybe `((a) or (b)) and (not c) and (not d)` can work.

(if that's true, then `disabledTestMarks` would not support any `"foo and bar"` anyway, though)
