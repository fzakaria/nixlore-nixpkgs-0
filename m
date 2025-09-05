From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pkgs/development/compilers/llvm:_add_replacemen?= =?utf-8?q?t_entrypoint_using_mak=E2=80=A6?=
Date: Fri, 05 Sep 2025 15:23:45 +0000
Message-ID: <436350.c3258769903@nixpkgs.nixlore.dev>
In-Reply-To: <436350@nixpkgs.nixlore.dev>
References: <436350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436350#issuecomment-3258769903
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/440273 will solve the LLVM 12 and 13 rebuilds, at least. The eval comparison currently shows this PR as removing `llvmPackages_19`, which seems… weird?

As far as ROCm goes, it seems like the two options would be to change its overrides in this PR to produce the same result (e.g. maybe overriding `buildPackages`/`targetPackages` with the vanilla package set would do it?), or to change it before this PR to do the override in a way that produces the result it gets here. Maybe @LunNova has opinions here on what the better option would be. We can of course follow up by adjusting ROCm to do whatever makes the most sense afterwards, but it shouldn’t be too hard to get the rebuilds down to 0 here, and it’s important for validating that changes like this aren’t causing regressions.
