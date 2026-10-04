From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Sun, 04 Oct 2026 03:44:26 +0000
Message-ID: <519655.c5976258985@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#issuecomment-5976258985
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I added the `_secret` list example, and I went ahead and fixed the shell escaping bug while I was at it. No reason to leave that gap.

I was having some trouble getting it to work with the previous method. It's working now by using `jq` for formatting, and sending everything uniformly through dynaconf's `@json` converter. No more big stack of converters for each type.

As a nice side effect, floats don't get truncated any more at 6 decimals. Also, subjectively, the code is a bit easier to read if anyone wants to modify it in the future. Both shell escaping and the float truncation are now exercised in the test too.
