From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/printing: migrate to remove PCRE usage
Date: Sun, 16 Aug 2026 10:07:48 +0000
Message-ID: <553268.r4945933216@nixpkgs.nixlore.dev>
In-Reply-To: <553268@nixpkgs.nixlore.dev>
References: <553268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553268#pullrequestreview-4945933216
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I might be mistaken, but it appears that this test does nothing PCRE-specific. This is purely about printing a `.txt` file and verifying CUPS generates output.

Maybe we can use `${pkgs.cups.out}/share/doc/cups/robots.txt` ?

Then this test would no longer depend on `pcre` at all, and `cups` is already a dependency.

Counterargument to this approach would be the possibility of `robots.txt` disappearing with a cups update .. but that risk also exists with every other file used here.
