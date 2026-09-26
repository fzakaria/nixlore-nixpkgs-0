From: "LCS-Dev-Ergos" <LCS-Dev-Ergos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_23.lldb: fix build on darwin
Date: Sat, 26 Sep 2026 17:36:09 +0000
Message-ID: <567008.c5848374298@nixpkgs.nixlore.dev>
In-Reply-To: <567008@nixpkgs.nixlore.dev>
References: <567008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567008#issuecomment-5848374298
X-GitHub-Login: LCS-Dev-Ergos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for running the review! The `lldb-manpages` failure isn't caused by this change: it fails the same way on master, on Linux as well (e.g. https://hydra.nixos.org/build/346824230), because LLDB 23's `docs/conf.py` now imports `llvm_sphinx` from `utils/docs`, which isn't part of the source we unpack for LLDB. I'd rather keep this PR to the codesign fix, but I'm happy to look at the manpages in a separate PR.
