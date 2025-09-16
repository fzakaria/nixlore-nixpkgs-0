From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: enable static build via CGO_ENABLED=0
Date: Tue, 16 Sep 2025 18:53:57 +0000
Message-ID: <440958.c3299962910@nixpkgs.nixlore.dev>
In-Reply-To: <440958@nixpkgs.nixlore.dev>
References: <440958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440958#issuecomment-3299962910
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not sure I understand the point of this if disabling cgo isn’t enough to make `pkgsStatic.wireguard-go` actually work.

The point is that `pkgs.wireguard-go` is then already linked statically, so there is no need for `pkgsStatic.wireguard-go` anymore ;-)  ... even though it would be nice, for consistency, if that one worked as well, and would e.g. just produce the very same derivation.

> Why does it not work? Maybe we can fix that!

I tried that, in several ways, and finally gave up. That's why I'm proposing disabling cgo instead. I don't see any downside to that approach, given that this is the most common way to compile Go programs anyways (also within nixpkgs).
