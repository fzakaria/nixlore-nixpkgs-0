From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.xmobar: fix for znver3
Date: Mon, 22 Sep 2025 14:10:51 +0000
Message-ID: <445229.c3319282135@nixpkgs.nixlore.dev>
In-Reply-To: <445229@nixpkgs.nixlore.dev>
References: <445229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445229#issuecomment-3319282135
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is caused by insufficient dead code elimination in the LLVM backend (it seems) of GHC. In effect this is the same issue as https://github.com/NixOS/nixpkgs/issues/140774. If you can confirm that this issue will happen with the LLVM backend in general, I'm happy to extend the workaround to any GHC with `useLLVM`.

Disabling separate bin outputs is not an acceptable solution since it will cause increased closure size for everyone and the issue seems to be triggered only by a backend that is not recommended by upstream for use on x86_64 anyways (and probably not really tested as well).
