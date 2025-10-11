From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solvespace: fix cmake build for versions before 3.2
Date: Sat, 11 Oct 2025 19:45:11 +0000
Message-ID: <450801.c3393618994@nixpkgs.nixlore.dev>
In-Reply-To: <450801@nixpkgs.nixlore.dev>
References: <450801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450801#issuecomment-3393618994
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's best to update to the newest unstable version as it already fixed this issue upstream. Or you can fetch the upstream patch here.

Not in favor of trying out the pre-release. Things will probably break. A patch changing exactly what we need is not available from upstream.

The failure is actually from mimalloc not building. The fix for this is to either:

- include the patch from the friendly Gentoo people https://github.com/NixOS/nixpkgs/pull/450858 which in the context of nixpkgs uses the mimalloc from nixpkgs.
- update the sources hash, which fetches up-to-date sources for mimalloc, which contains the fixed CMakeLists.txt.

Edit: Actually, another option would be replacing the dependencies that it pulls in via submodules with stuff from nixpkgs. Only libdxfrw seems not to be packaged. I'll leave this for the maintainer of this package to decide.

Closing in favor for #450858
