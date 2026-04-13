From: "soramanew" <soramanew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-symbols: preserve upstream font filenames
Date: Mon, 13 Apr 2026 14:02:21 +0000
Message-ID: <506383.c4236963377@nixpkgs.nixlore.dev>
In-Reply-To: <506383@nixpkgs.nixlore.dev>
References: <506383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506383#issuecomment-4236963377
X-GitHub-Login: soramanew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird that it would affect anything. I haven't noticed any slowdowns in my Qs shell.
> Anyway, LGTM.

Main issue is that Nix provides woff2 variants of the fonts as well, and Qt apparently prioritises them when the ttf is not named like that (and woff2s are slow in Qt).

Anyways, this shouldn't be needed any more with the new Quickshell pragma to disable woff2s, though it might still help if any other Qt applications use material symbols.
