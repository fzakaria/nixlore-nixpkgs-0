From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pkgs/development/compilers/llvm:_add_replacemen?= =?utf-8?q?t_entrypoint_using_mak=E2=80=A6?=
Date: Tue, 09 Sep 2025 00:22:29 +0000
Message-ID: <436350.c3268432531@nixpkgs.nixlore.dev>
In-Reply-To: <436350@nixpkgs.nixlore.dev>
References: <436350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436350#issuecomment-3268432531
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m curious why you need the `builtins.toString` – does this somehow make `postPatch` become `null` sometimes or something?

On further investigation I shouldn't need to change that. I accidentally exposed new attributes from the original scope such as `llvm-manpages`, causing a failure to eval because of how those set `postPatch` to null. If I don't expose those attributes then there's no need to change this yet.

> A very silly thing you could do would be `overrideLlvmPackagesRocm = f: llvmPackagesRocm.overrideScope (final: prev: f { inherit final prev; });`

That will make the ROCm 6.4.x bump PR less annoying for future me to rebase so I kinda prefer going with that.

Third attempt: 76144e608f19b1a83af3b2b531c418c486a4b2ad
