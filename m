From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: load a potential system wide git config file
Date: Thu, 26 Nov 2026 16:09:12 +0000
Message-ID: <579716.c7197252066@nixpkgs.nixlore.dev>
In-Reply-To: <579716@nixpkgs.nixlore.dev>
References: <579716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579716#issuecomment-7197252066
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is this a breaking change? It just fixes that we break expected features from git by setting `credential.helper = osxkeychain`. This already works like this on Linux and is the expected way according to the documentation, so this is a bug fix in my eyes.

Because users may have config in their `/etc/gitconfig` that they don't want and don't expect Nixpkgs' git to read.

I agree this is a bug fix, but given the current behaviour has been in place for a very long time, it seems likely to me that people will have adapted to it and may have come to rely on it. That doesn't mean we shouldn't fix the problem, but I do think we should give people who might rely on this behaviour a warning that it's going to change.
