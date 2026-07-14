From: "eztakesin" <eztakesin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libffi: trampoline allocation asserts on macOS 27 beta, breaking python "import ctypes"
Date: Tue, 14 Jul 2026 09:32:01 +0000
Message-ID: <541367.c4967524620@nixpkgs.nixlore.dev>
In-Reply-To: <541367@nixpkgs.nixlore.dev>
References: <541367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541367#issuecomment-4967524620
X-GitHub-Login: eztakesin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I've observed this. I'm not sure there's too much we can do in the absence of a source release; IIRC the official libffi has its own problems on Darwin, but Randy would probably remember better than myself.
> 
> We could potentially stop stripping its headers and stubs from the SDK and let things link directly against the system's version.
> 
> (Did you read the automation policy before ticking its checkbox?)

@reckenrode Ran both of your suggestions on the affected machine. Root cause found.

### Why dlopen fails

Called `dlopen` on the trampoline dylib directly and captured `dlerror()`:

```
dlopen(/nix/store/…-libffi-40/lib/libffi-trampolines.dylib, 0x0002): tried:
'…/libffi-trampolines.dylib' (chained fixups, seg_count exceeds number of segments), …
```

**`chained fixups, seg_count exceeds number of segments`** — the macOS 27 dyld now validates the chained-fixups metadata against the load commands and rejects the dylib as structurally malformed. The nix-built trampoline dylib (linked by our cctools ld) declares more segments in its chained-fixups starts than it has; older dyld tolerated the mismatch, 27's does not. It never gets to code signing:

- re-signing a copy (`codesign --force --sign -`) fails identically, so it is not a signature/AMFI problem;
- the signature on our dylib is a normal `adhoc,linker-signed` one;
- `/usr/lib/libffi-trampolines.dylib` (system) dlopens fine on the same kernel.

### Your experiment: use the system trampoline dylib — works

Rebuilt `libffi` with the `substituteInPlace` for `src/closures.c` reverted (i.e. keep `/usr/lib`):

```console
$ ./ffitest   # ffi_closure_alloc + ffi_prep_closure_loc + call, linked against that build
closure call ret=42
```

End-to-end closure allocation works when the trampoline dylib comes from the OS.

### A hermetic alternative: `-no_fixup_chains`

Building the (otherwise unmodified) package with the linker told not to emit chained fixups also fixes it, without depending on `/usr/lib`:

```nix
libffi.overrideAttrs (old: {
  NIX_LDFLAGS = (old.NIX_LDFLAGS or "") + " -no_fixup_chains";
})
```

```console
$ ./dltest /nix/store/…-libffi-apple-nofixupchains-40/lib/libffi-trampolines.dylib
dlopen OK
$ ./ffitest-nofixup
closure call ret=42
```

So the underlying bug looks like cctools ld emitting invalid chained-fixups metadata for this dylib's unusual segment layout, which macOS 27 is the first to enforce. Scoping `-no_fixup_chains` to the trampoline dylib (or the whole package) would keep the build hermetic; falling back to `/usr/lib` also works if you prefer matching Apple's runtime.

Happy to test a PR either way.

---

Re the automation policy: yes — the report was drafted with AI assistance, and I ticked the box after reading the policy. Every command and result in it (and in this comment) was executed and verified by hand on the affected machine.
