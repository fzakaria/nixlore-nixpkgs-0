From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Sun, 03 May 2026 12:06:15 +0000
Message-ID: <516017.r4216274108@nixpkgs.nixlore.dev>
In-Reply-To: <516017@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#pullrequestreview-4216274108
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@Feyorsh 

I've found the issue with fonts in `nethack-x11`. https://github.com/NetHack/NetHack/pull/923 introduces the `ENHANCED_SYMBOLS` flag to enable Unicode support, it uses `XQueryFont` which calls an exception handler, instead of falling back properly when fonts are not available (as it is supposed to). 

tl;dr This is an upstream problem, disabling `ENHANCED_SYMBOLS` fixes it for now.

link to upstream issue https://github.com/NetHack/NetHack/issues/1508
