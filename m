From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sbcl on darwin
Date: Tue, 28 Oct 2025 01:48:54 +0000
Message-ID: <456347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456347
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix build .#sbcl

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

TODO

### Relevant log output

```console
2025-10-28T01:38:14.0610880Z Status:
2025-10-28T01:38:14.0612340Z  Skipped (broken):   compiler.pure.lisp / FULL-WARNING-FOR-UNDEFINED-TYPE-IN-CL
2025-10-28T01:38:14.0613820Z  Skipped (broken):   compiler.pure.lisp / SINGLE-WARNING-FOR-SINGLE-UNDEFINED-TYPE
2025-10-28T01:38:14.0614280Z  Skipped (broken):   debug.pure.lisp / FAST-VALID-TAGGED-POINTER-P
2025-10-28T01:38:14.0615520Z  Expected failure:   dynamic-extent.pure.lisp / (DX-LIST MAKE-LIST)
2025-10-28T01:38:14.0616170Z  Expected failure:   dynamic-extent.pure.lisp / COPY-STRUCTURE-DX
2025-10-28T01:38:14.0616680Z  Expected failure:   dynamic-extent.pure.lisp / AUTO-DX-RECURSIVE-REF.STACK-ALLOCATES
2025-10-28T01:38:14.0617500Z  Expected failure:   dynamic-extent.pure.lisp / AUTO-DX-RECURSIVE-REF-2.STACK-ALLOCATES
2025-10-28T01:38:14.0618560Z  Skipped (broken):   dynamic-extent.pure.lisp / PUSH+DX+MV-CALL
2025-10-28T01:38:14.0619050Z  Skipped (broken):   gethash-concurrency.pure.lisp / (HASH-TABLE UNSYNCHRONIZED)
2025-10-28T01:38:14.0619480Z  Skipped (broken):   hash.pure.lisp / (HASH-TABLE GC-SMASHED-CELL-LIST)
2025-10-28T01:38:14.0619880Z  Expected failure:   hash.pure.lisp / SXHASH-ON-DISPLACED-STRING
2025-10-28T01:38:14.0620320Z  Skipped (broken):   map-refs.pure.lisp / MAP-REFERENCING-OBJS
2025-10-28T01:38:14.0620790Z  Expected failure:   selfbuild-output.pure.lisp / MAKE-LIST-%MAKE-LIST-NOT-CALLED
2025-10-28T01:38:14.0621480Z  Skipped (broken):   type.pure.lisp / (TYPE-DERIVATION LOGICAL-OPERATIONS SCALING)
2025-10-28T01:38:14.0622180Z  Expected failure:   block-compile.impure.lisp / BLOCK-COMPILE-TOP-LEVEL-CLOSURES.SAME-ENVIRONMENT.LOCAL-CALLS
2025-10-28T01:38:14.0622770Z  Expected failure:   compiler-2.impure.lisp / TOP-LEVEL-CLOSURE-SEPARATE-COMPONENT
2025-10-28T01:38:14.0623280Z  Expected failure:   compiler-2.impure.lisp / TOP-LEVEL-CLOSURE-SEPARATE-COMPONENT.2
2025-10-28T01:38:14.0623810Z  Expected failure:   full-eval.impure.lisp / INLINE-FUN-CAPTURES-DECL
2025-10-28T01:38:14.0624240Z  Expected failure:   reader.impure.lisp / (SHARP= EQUALP HASH-TABLE KEY)
2025-10-28T01:38:14.0624790Z  Expected failure:   reader.impure.lisp / (SHARP= MAKE-ARRAY DISPLACED-TO)
2025-10-28T01:38:14.0625290Z  Skipped (broken):   run-program.impure.lisp / (RUN-PROGRAM AUTOCLOSE-STREAMS)
2025-10-28T01:38:14.0625730Z  Skipped (broken):   run-program.impure.lisp / (RUN-PROGRAM PTY-STREAM)
2025-10-28T01:38:14.0626150Z  Expected failure:   traceroot.impure.lisp / (SEARCH-ROOTS STACK-INDIRECT)
2025-10-28T01:38:14.0626660Z  Expected failure:   traceroot.impure.lisp / TRACEROOT-COLLAPSE-LISTS
2025-10-28T01:38:14.0627090Z  Expected failure:   traceroot.impure.lisp / (SEARCH-ROOTS SIMPLE-FUN)
2025-10-28T01:38:14.0627490Z  Expected failure:   traceroot.impure.lisp / SEARCH-FOR-SYMBOL-NAME
2025-10-28T01:38:14.0627870Z  Invalid exit status: run-program.test.sh
2025-10-28T01:38:14.0628220Z  (69 tests skipped for this combination of platform and features)
2025-10-28T01:38:14.0922120Z test failed, expected 104 return code, got 1
2025-10-28T01:38:14.4020830Z error: Cannot build '/nix/store/vqk60wqdlp6bhqz91zxij07p4fdx3jah-sbcl-2.5.7.drv'.
2025-10-28T01:38:14.4021890Z        Reason: builder failed with exit code 1.
2025-10-28T01:38:14.4022310Z        Output paths:
2025-10-28T01:38:14.4022740Z          /nix/store/ymdfbg1kxca2yf687zby4pbpkizm943h-sbcl-2.5.7
2025-10-28T01:38:14.4023150Z        Last 25 log lines:
2025-10-28T01:38:14.4023580Z        >  Expected failure:   dynamic-extent.pure.lisp / COPY-STRUCTURE-DX
2025-10-28T01:38:14.4024300Z        >  Expected failure:   dynamic-extent.pure.lisp / AUTO-DX-RECURSIVE-REF.STACK-ALLOCATES
2025-10-28T01:38:14.4025140Z        >  Expected failure:   dynamic-extent.pure.lisp / AUTO-DX-RECURSIVE-REF-2.STACK-ALLOCATES
2025-10-28T01:38:14.4025720Z        >  Skipped (broken):   dynamic-extent.pure.lisp / PUSH+DX+MV-CALL
2025-10-28T01:38:14.4026200Z        >  Skipped (broken):   gethash-concurrency.pure.lisp / (HASH-TABLE UNSYNCHRONIZED)
2025-10-28T01:38:14.4026750Z        >  Skipped (broken):   hash.pure.lisp / (HASH-TABLE GC-SMASHED-CELL-LIST)
2025-10-28T01:38:14.4028360Z        >  Expected failure:   hash.pure.lisp / SXHASH-ON-DISPLACED-STRING
2025-10-28T01:38:14.4029100Z        >  Skipped (broken):   map-refs.pure.lisp / MAP-REFERENCING-OBJS
2025-10-28T01:38:14.4029530Z        >  Expected failure:   selfbuild-output.pure.lisp / MAKE-LIST-%MAKE-LIST-NOT-CALLED
2025-10-28T01:38:14.4029960Z        >  Skipped (broken):   type.pure.lisp / (TYPE-DERIVATION LOGICAL-OPERATIONS SCALING)
2025-10-28T01:38:14.4030560Z        >  Expected failure:   block-compile.impure.lisp / BLOCK-COMPILE-TOP-LEVEL-CLOSURES.SAME-ENVIRONMENT.LOCAL-CALLS
2025-10-28T01:38:14.4031130Z        >  Expected failure:   compiler-2.impure.lisp / TOP-LEVEL-CLOSURE-SEPARATE-COMPONENT
2025-10-28T01:38:14.4031870Z        >  Expected failure:   compiler-2.impure.lisp / TOP-LEVEL-CLOSURE-SEPARATE-COMPONENT.2
2025-10-28T01:38:14.4032360Z        >  Expected failure:   full-eval.impure.lisp / INLINE-FUN-CAPTURES-DECL
2025-10-28T01:38:14.4032750Z        >  Expected failure:   reader.impure.lisp / (SHARP= EQUALP HASH-TABLE KEY)
2025-10-28T01:38:14.4033160Z        >  Expected failure:   reader.impure.lisp / (SHARP= MAKE-ARRAY DISPLACED-TO)
2025-10-28T01:38:14.4033690Z        >  Skipped (broken):   run-program.impure.lisp / (RUN-PROGRAM AUTOCLOSE-STREAMS)
2025-10-28T01:38:14.4034470Z        >  Skipped (broken):   run-program.impure.lisp / (RUN-PROGRAM PTY-STREAM)
2025-10-28T01:38:14.4035630Z        >  Expected failure:   traceroot.impure.lisp / (SEARCH-ROOTS STACK-INDIRECT)
2025-10-28T01:38:14.4036150Z        >  Expected failure:   traceroot.impure.lisp / TRACEROOT-COLLAPSE-LISTS
2025-10-28T01:38:14.4036590Z        >  Expected failure:   traceroot.impure.lisp / (SEARCH-ROOTS SIMPLE-FUN)
2025-10-28T01:38:14.4037050Z        >  Expected failure:   traceroot.impure.lisp / SEARCH-FOR-SYMBOL-NAME
2025-10-28T01:38:14.4037480Z        >  Invalid exit status: run-program.test.sh
2025-10-28T01:38:14.4037830Z        >  (69 tests skipped for this combination of platform and features)
2025-10-28T01:38:14.4038210Z        > test failed, expected 104 return code, got 1
2025-10-28T01:38:14.4038640Z        For full logs, run:
2025-10-28T01:38:14.4039020Z          nix log /nix/store/vqk60wqdlp6bhqz91zxij07p4fdx3jah-sbcl-2.5.7.drv
```

### Additional context
A previous working nixpkgs-unstable commit - 2fbfb821ecd9b238477e64fb8bc3724112f4e7b3
### System metadata
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/662jhmbp6c94zmk1nrsrc5mid4qbgnzm-source`

### Notify maintainers

@7c6f434c @lukego @nagy @Uthar @hraban

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456347
