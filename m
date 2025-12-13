From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Sat, 13 Dec 2025 06:01:24 +0000
Message-ID: <462164.c3649020867@nixpkgs.nixlore.dev>
In-Reply-To: <462164@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#issuecomment-3649020867
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like having these discussions, but my primary motivator for Dash over Bash was that these scripts are mostly trivial & don’t require any Bash features so it’s overkill to us Bash—especially when a script was already POSIX-compliant so could be executed more portably (meaning not wrapped in a Nix script). It also doesn’t need to the dichotomy of “if not Bash, then C/C++Rust/Zig/Ada/ATS” as there are reasonable ‘wins’ in the middle.

The larger discussion should be picking Dash over Bash more broadly as Debian, Ubuntu, & Void do. It’s smaller (size & attack surface), executes/starts up faster, & while complying to POSIX-standards:

* https://wiki.ubuntu.com/DashAsBinSh
* https://wiki.debian.org/Shell
* https://lists.debian.org/debian-release/2007/07/msg00027.html

Nix could benefit from this broadly—such as trivial-builders favoring it with a `checkbashisms` in the `checkPhase`—but this isn’t the place for that bigger discussion.
