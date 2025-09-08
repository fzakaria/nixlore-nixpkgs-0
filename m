From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pkgs/development/compilers/llvm:_add_replacemen?= =?utf-8?q?t_entrypoint_using_mak=E2=80=A6?=
Date: Mon, 08 Sep 2025 17:54:06 +0000
Message-ID: <436350.c3267325388@nixpkgs.nixlore.dev>
In-Reply-To: <436350@nixpkgs.nixlore.dev>
References: <436350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436350#issuecomment-3267325388
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that looks good to me, and adding it to this PR seems like a good fix.

I’m curious why you need the `builtins.toString` – does this somehow make `postPatch` become `null` sometimes or something?

I have no idea why `nixfmt` wants to split the function on another line. It seems to only happen because there’s two parameters? A very silly thing you could do would be `overrideLlvmPackagesRocm = f: llvmPackagesRocm.overrideScope (final: prev: f { inherit final prev; });` and then `overrideLlvmPackagesRocm (scope: … scope.final … scope.prev …)`. But actually, I think squashing these two commits shouldn’t be too bad, because you can choose “ignore whitespace” and it should give more or less the same result. Still, it’s unfortunate for `git blame` and so on. cc @NixOS/nix-formatting
