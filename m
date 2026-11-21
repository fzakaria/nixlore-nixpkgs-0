From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-blosc2: fix heap buffer overflow in zfp compressors
Date: Sat, 21 Nov 2026 12:27:13 +0000
Message-ID: <591157.c7062575835@nixpkgs.nixlore.dev>
In-Reply-To: <591157@nixpkgs.nixlore.dev>
References: <591157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591157#issuecomment-7062575835
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're absolutely right, and I agree with your point. Disabling the test without properly investigating the failure would have risked hiding a real bug.
I investigated the crash using Guard Malloc (`libgmalloc`) and LLDB. The investigation revealed an actual heap buffer overflow in the ZFP compressors in `blosc2-zfp.c`.
The compressors checked whether the compressed output was smaller than the input, but failed to check whether it also fit into the actual output buffer. This could result in an out-of-bounds write during `memcpy()`, corrupting the heap.
I've replaced the original approach with a proper fix. The patch adds the missing output-buffer size check to all three ZFP compressors. If the compressed data does not fit, the compressor returns 0, allowing Blosc to store the block uncompressed instead.
I've also verified the fix on aarch64-darwin:

* All 1651 tests pass for the standard c-blosc2 variant.
* All 1650 tests pass for the ZFP 8-bit variant, including `gen_plugins_corpus`.
* hdf5plugin (Python 3.13 and 3.14), silx, python-blosc2 and tables build successfully.

No tests are disabled anymore.
I'll also report the underlying issue upstream to Blosc.
Thanks for raising this concern.

Claude Code (Claude Opus 5.5) assisted with debugging, developing the patch and the test builds. I reviewed and understood the changes myself.
