From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autossh-ng: init: autossh without autossh
Date: Sun, 22 Feb 2026 09:41:26 +0000
Message-ID: <490769.c3940592360@nixpkgs.nixlore.dev>
In-Reply-To: <490769@nixpkgs.nixlore.dev>
References: <490769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490769#issuecomment-3940592360
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A comment on the StackExchange question suggested adding `-o "UserKnownHostsFile=/dev/null" -o "StrictHostKeyChecking=no"` which seems sound.
> 
> I also want this, so I'm going to grab a copy of the module and run it.

This is a good observation. The trade-off here is that `StrictHostKeyChecking=no` makes for a better first-use experience and avoids the connection breaking when the host key changes, at the expense of increased risk of AiTM attacks.

While I think `StrictHostKeyChecking=no` is often a sensible choice, I don't think we should be making that choice for users - it would be better to expose this as a module option without default value (and then another option to set the known host(s) file, only used when the checking is enabled).
