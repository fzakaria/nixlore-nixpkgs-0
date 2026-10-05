From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlivePackages.minted: fix compatibility with Python 3.14
Date: Mon, 05 Oct 2026 08:46:36 +0000
Message-ID: <569745.r5412039859@nixpkgs.nixlore.dev>
In-Reply-To: <569745@nixpkgs.nixlore.dev>
References: <569745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569745#pullrequestreview-5412039859
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

I tested it onto current nixos-unstable, and minted works again.

A minor concern: the wheel is zipped again inside a fixed-output derivation, so the pinned hash also depends on how Python and zlib compress. Because the derivation's identity is the pinned hash, not its inputs, a Python or zlib update doesn't trigger a rebuild. A changed result would only show up as a hash mismatch when someone builds it from scratch. I'm not knowledgeable enough to judge whether this needs fixing. One option might be to do the patching in minted.postFixup, which isn't fixed-output.
