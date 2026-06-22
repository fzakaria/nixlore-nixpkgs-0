From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.attrsets.concatMapAttrs: rewrite for efficiency
Date: Mon, 22 Jun 2026 02:16:11 +0000
Message-ID: <534062.c4764141406@nixpkgs.nixlore.dev>
In-Reply-To: <534062@nixpkgs.nixlore.dev>
References: <534062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534062#issuecomment-4764141406
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added a `reverseList` to match the previous behavior.. With the original implementation, if multiple calls set the same key, the last one takes precedence. With `listToAttrs`, the first one wins, so we need to reverse beforehand.

Do we really need to keep this detail the same? I'd assume at least nothing in Nixpkgs relies on this undocumented behaviour.
