From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Mon, 28 Sep 2026 16:43:24 +0000
Message-ID: <563623.c5874463399@nixpkgs.nixlore.dev>
In-Reply-To: <563623@nixpkgs.nixlore.dev>
References: <563623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623#issuecomment-5874463399
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Ghidra dev confirmed that the timestamps are not used internally and can be deleted safely, so I think the clean fix is to remove them upstream rather than move the JavaHelp files out of the package. I'll prepare a small Ghidra PR for that.

For nixpkgs, I'll probably carry the same change as a temporary patch so the package becomes reproducible before an upstream release contains the fix.

Also, I don't think hacking the system clock is necessary because source-level patch is narrower, cleaner, and we already know that the timestamp is unnecessary.
