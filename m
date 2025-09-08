From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_haskellPackages.*:_don=E2=80=99t_depend_on_GHC?= =?utf-8?q?=E2=80=99s_LLVM_version?=
Date: Mon, 08 Sep 2025 03:03:07 +0000
Message-ID: <441101.c3264413330@nixpkgs.nixlore.dev>
In-Reply-To: <441101@nixpkgs.nixlore.dev>
References: <441101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441101#issuecomment-3264413330
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theoretically this could result in clashes when combined with `forceLlvmCodegenBackend`, but in practice that never happens, because `forceLlvmCodegenBackend` is used for exactly two packages on GHC 9.6.3 and nothing else; [see also](https://github.com/NixOS/nixpkgs/pull/440761#issuecomment-3264376118). (And also there are other existing LLVM dependencies not pinned in this way that would presumably risk similar clashes.)
