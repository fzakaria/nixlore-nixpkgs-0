From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: fix Japanese text selection with patched luajit
Date: Sat, 10 Jan 2026 00:33:04 +0000
Message-ID: <478448.c3731138644@nixpkgs.nixlore.dev>
In-Reply-To: <478448@nixpkgs.nixlore.dev>
References: <478448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478448#issuecomment-3731138644
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for taking my review into account.

While it's best to not use vendored dependencies, lua can be embedded and in this case, since they patch lua, I wonder what's the easier to maintain between these 2 options:
1. can we retreive patches and luajit version from https://github.com/koreader/koreader-base/tree/master/thirdparty/luajit and expose those to the cmake build process ?
2. add the patched luajit to nixpkgs and patch koreader to use that luajit. It's not clear to me how it works in their build system ? does koreader detect nix's luajit and skip the build of its patched version ?

In case you prefer to follow 2:
- you could fetch the patches from https://github.com/koreader/koreader-base/tree/master/thirdparty/luajit directly and grep the luajit revision from the CMakeList ? might make updates less manual. In the neovim-nightly-overlay we grep the CMake dependencies (they live in a *.txt so it's easier then regexing the CMakeLists.txt: https://github.com/nix-community/neovim-nightly-overlay/blob/master/flake/packages/neovim-dependencies.nix)
- I find it a bit weird to expose "luajit_koreader" in all-packages.nix since no one is going to use it apart from koreader ? I would have overriden luajit in the koreader package.nix itself (exposing the resulting derivation via passthru ).

As a sidenote you mentioned the "coco" luajit but koreader seems to use luajit with just a few patches: does that mean coco got merged into luajit itself, or was that a red herring ?

I've approved the PR, my reviews are optional comments, you are the maintainer of the project, do what you think is best for you ;) if you dont have merge rights, ping me when you think it's ready.
