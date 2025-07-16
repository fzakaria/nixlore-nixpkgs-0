From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk8: disable structuredAttrs
Date: Wed, 16 Jul 2025 23:34:24 +0000
Message-ID: <425561.c3081778212@nixpkgs.nixlore.dev>
In-Reply-To: <425561@nixpkgs.nixlore.dev>
References: <425561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425561#issuecomment-3081778212
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, so I think it's safe to say this is actually properly documented, just not implemented correctly in nixpkgs? In that case we should probably raise an issue about that?

I think it's the best approach.

There are some questions that should be answered before a global fix is proposed:

- is `getAllOutputNames` supposed to return output names in order or is this something that was never guaranteed and derivations that rely on this are simply wrong and need to be fixed?
- what is the best way to fix this? (I have some thoughts on this but I would like to hear more experienced people on this)

That and taking into consideration that a global fix would cause a mass rebuild is enough, imo, to warrant a "rfc" (idk if nixpkgs has rfcs or not) on this matter
