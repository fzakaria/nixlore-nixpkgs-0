From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Tue, 01 Sep 2026 09:10:23 +0000
Message-ID: <544033.c5491666194@nixpkgs.nixlore.dev>
In-Reply-To: <544033@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#issuecomment-5491666194
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was the Python stuff not necessary before, or just broken?

CMake automatically finds the correct Python path (Python 3.14 is default), but if you try to override it with your own python (with bundled libs. I tried Python 3.13), it still finds the Python 3.14 path, and tries to load that one at startup, which fails. This is probably because transitive dependencies pull nixpkgs' default pkgs.python3 in the build env.
