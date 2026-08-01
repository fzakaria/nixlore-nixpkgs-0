From: "nirvdrum" <nirvdrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Sat, 01 Aug 2026 06:10:17 +0000
Message-ID: <544808.c5150127230@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5150127230
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened #547974 before seeing this PR. I think what I had may be a simpler solution and it doesn't crash for me on x86-64 Linux. I have to try on Darwin still.

I'm new to all this auto-patching in Nix, so hopefully I didn't bungle it. But, I found that the `autoPatchelf` process was relocating data in such a way that it overwrote the `_init` function, leading to a segfault. I had an LLM go through and run `readelf` on each of the binary files in the AppImage and, as far as I can tell, they all resolve their dependencies via `$ORIGIN`-relative paths (or have no rpath at all) and so don't need to be patched. Consequently, I removed the `autoPatchelfHook` native build input and its related dependencies. I set `dontAutoPatchelf = true;` more as a sign post than anything else -- without the build dependency the `patchelf` hook won't run anyway -- so we could easily drop that if it's not helpful.

If it's better for me to open a new PR I'm happy to do that. I'm also happy to have you pick the parts out of my PR that work for you. Just note that my PR was AI-assisted, as attributed in the commit message.
