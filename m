From: "frozolotl" <frozolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 5.0.1 -> 5.1.0
Date: Thu, 26 Mar 2026 17:30:00 +0000
Message-ID: <502842.c4136841122@nixpkgs.nixlore.dev>
In-Reply-To: <502842@nixpkgs.nixlore.dev>
References: <502842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502842#issuecomment-4136841122
X-GitHub-Login: frozolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Were you able to perform an HIP (non-RT) Cycles GPU render? It segfaults for me, but it also segfaults on 5.0.1 so…

Oh, that's good to know! I actually am too suffering from that same segfault you are talking about. I originally assumed it was an issue with my GPU because no one else seemed to have that issue from what I could tell.
I managed to test this PR because system-wide I still had ROCm 7.1.1 in use, which Blender did use.

I have been debugging this a bit since I published this PR. Let me share what I know:
I know that ROCm 7.1.1 works, while [7.2.0](https://github.com/NixOS/nixpkgs/pull/484792) does not. ROCm 7.2.1 doesn't fix the issue (I will create a PR once I was able to make things work).

Looking at the backtrace, it seems that rocm-comgr calls rocm-llvm, which—surprisingly—calls LLVM-lib 19 (even though it should be LLVM 22.0.0!). The reason for this is that OpenShadingLanguage imports LLVM-lib 19.
Switching to LLVM 22.1.0 does not fix the issue. However, disabling OpenShadingLanguage does!

I'll be back later. Hopefully I'll find a fix that does not involve disabling OSL.

---

If anyone needs a temporary fix, switching `true` to `false` [here](https://github.com/frozolotl/nixpkgs/blob/87bc1235066a3ffeaeecdab9ed794413a99b0ab5/pkgs/by-name/bl/blender/package.nix#L179) should be all that's needed (of course, at the cost of some functionality).
Alternatively, reverting https://github.com/NixOS/nixpkgs/pull/484792 would likely also do it.
