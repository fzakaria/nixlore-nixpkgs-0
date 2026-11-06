From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime-legacy1: fix dynamic loading for IGC
Date: Fri, 06 Nov 2026 04:37:12 +0000
Message-ID: <576944.c6677020957@nixpkgs.nixlore.dev>
In-Reply-To: <576944@nixpkgs.nixlore.dev>
References: <576944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576944#issuecomment-6677020957
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ocloc` in this package has the same problem. `libocloc.so` is not in this `patchelf` list, so `ocloc` cannot find IGC and exits with code 250:

```
Error! Loading of FCL library has failed! Filename: libigdfcl.so.2
```

The main `intel-compute-runtime` package already includes `$out/lib/libocloc.so` in its list. Adding it here would fix this too:

```diff
       $out/lib/intel-opencl/libigdrcl.so \
-      $drivers/lib/libze_intel_gpu.so.1
+      $drivers/lib/libze_intel_gpu.so.1 \
+      $out/lib/libocloc.so
```

I built this PR at 286581d with that line added. `ocloc-24.35.1 compile -file t.cl -device cfl` then exited 0 with no `LD_LIBRARY_PATH` and loaded `libigdfcl.so.2` and `libigc.so.2` from the package's IGC.

This comment was drafted with Claude Code (Claude Opus 5.5).
