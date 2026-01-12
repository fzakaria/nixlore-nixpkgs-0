From: "mattrobenolt" <mattrobenolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: use setupHook attribute on zig derivation
Date: Mon, 12 Jan 2026 03:21:06 +0000
Message-ID: <473413.c3736750593@nixpkgs.nixlore.dev>
In-Reply-To: <473413@nixpkgs.nixlore.dev>
References: <473413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473413#issuecomment-3736750593
X-GitHub-Login: mattrobenolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👋 I am not so much a nix expert here, but I think this is backwards incompatible change for existing uses of zig in devShells.

I think this surfaces this issue more bluntly: https://github.com/NixOS/nixpkgs/issues/270415

Since now there's not a separate `zig.hook` derivation. So this leaves `ZIG_GLOBAL_CACHE_DIR` in the devShell pointing to a temp dir that no longer exists, causing zig builds to fail.

I worked around this by adding `unset ZIG_GLOBAL_CACHE_DIR` in my shellHook, but just flagging this as a potential issue when I pulled in this change.
