From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-blosc2: fix heap buffer overflow in zfp compressors
Date: Sun, 22 Nov 2026 10:26:21 +0000
Message-ID: <591157.c7077792743@nixpkgs.nixlore.dev>
In-Reply-To: <591157@nixpkgs.nixlore.dev>
References: <591157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591157#issuecomment-7077792743
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for being open to disabling the test. However, I would prefer to keep the patch, because it fixes an actual memory bug and does not just work around a failing test.

The test does not fail randomly: it uncovers a heap buffer overflow in `plugins/codecs/zfp/blosc2-zfp.c`. The ZFP compressors do check whether the compressed data is smaller than the input, but not whether it actually fits into the provided output buffer. As a result, `memcpy()` can write past the end of the buffer and corrupt the heap.

Disabling the test would only hide the symptom. The bug would remain in the shipped library and could affect anyone who uses the ZFP compression of c-blosc2. Depending on the data, this can lead to crashes or silent memory corruption.

The patch itself is small and fixes the cause directly: all three ZFP compressors get the missing size check. If the compressed data does not fit into the output buffer, the compressor returns 0. Blosc can then store the block uncompressed. This matches the intended behavior for other codecs.

The fix has already been submitted as Blosc/c-blosc2#888; the underlying bug is documented in Blosc/c-blosc2#887.

I can add a comment to the patch saying that it has to be removed as soon as an upstream release with this fix is available. Alternatively, I can replace the local patch with `fetchpatch` based on the upstream commit. However, I think an automatic condition for disabling the patch would be unnecessarily complicated.

Disabling the test would also mean a change to the c-blosc2 derivation. The dependent packages would therefore have to be rebuilt in both variants. On my x86_64-linux machine, this affects around 290 derivations.

I'm still running the Linux review and will post it afterwards.

If you still prefer disabling the test, I can of course do that. My preference, however, would be to fix the actual memory bug now instead of leaving it in nixpkgs until the next upstream release.

---

This comment was written by me in German and machine-translated.
