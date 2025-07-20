From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Sun, 20 Jul 2025 08:04:34 +0000
Message-ID: <426828.c3094180661@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3094180661
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it maybe does feel unfortunate aspects like extent of laziness aren't as easy to test.

Basically, the only "laziness" that matters here is that the top-level document list on an option should not be strict in any other values. That is, it should not depend on any conditionals or such. This is important, because no matter what we do, the module system is always strict in option definitions (because they are always checked for `_type`). In practice, this means that the definition value should be just a list literal expression (which is not strict in the value of anything) to avoid "infinite recursion" issues.

All other parts of the document don't really need to be "lazy"; we're passing it directly into `toJSON` anyways, which does a deep eval in one go, so it doesn't matter.
