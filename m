From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Mon, 20 Jul 2026 16:26:41 +0000
Message-ID: <543561.c5024572808@nixpkgs.nixlore.dev>
In-Reply-To: <543561@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#issuecomment-5024572808
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it seems the extension might actually have trouble activating?

But if we fixed the loop condition, wouldn't that still be caught by `checkState("ACTIVE", extension)` below the loop?

https://github.com/NixOS/nixpkgs/blob/843cc709e90f5803e561b69a785ce14700af8fff/nixos/tests/gnome-extensions.nix#L149-L152

So AIUI, the failure we're seeing is only an intermittent `ACTIVATING` state (which we're currently not catching correctly due to the faulty condition) and ddterm eventually activates correctly.
