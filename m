From: "bodby" <bodby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: factorPackages.buildFactorApplication: does not appear to cache the compiler
Date: Tue, 20 Oct 2026 16:18:51 +0000
Message-ID: <576467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576467
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Factor appears to (emphasis on "appears to"!! I don't know what it's doing!) bootstrap itself whenever I change a project packaged with `buildFactorApplication`. Notably, it hangs on "Building with POPCNT support" for a long time.

### Steps to reproduce

Create a new directory with the following two files and `nix-build`.
```nix
# default.nix
{
  pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixpkgs-unstable.tar.gz") {
    config = { };
    overlays = [ ];
  },
}:
pkgs.factorPackages.buildFactorApplication {
  name = "hello";
  src = ./.;
  enableDefaults = false;
}
```
```factor
! hello/hello.factor
USE: io
IN: hello

: main ( -- ) "Hello" print ;

MAIN: main
```
Alternatively, I tried to build the `hello` test in `pkgs/development/compilers/factor-lang/test/hello-world` and it also froze on the above with
```bash
nix-build --expr 'with import <nixpkgs> { }; callPackage ./default.nix { inherit (factorPackages) buildFactorApplication buildFactorVocab; }'
```
which very likely isn't right, but :(

### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      packages.x86_64-linux.default = pkgs.factorPackages.buildFactorApplication {
        name = "hello";

        src = pkgs.writeTextDir "hello/hello.factor" ''
          USE: io
          IN: hello

          : main ( -- ) "Hello" print ;

          MAIN: main
        '';
      };
    };
}
```
### Expected behaviour

Does not take forever to compile/doesn't output anything that sounds like recompiling upstream Factor vocabs.

### Screenshots

_No response_

### Relevant log output
```console
this derivation will be built:
  /nix/store/z0c84drpzkjpz3fmpmlv448s55hs7z6q-hello.drv
building '/nix/store/z0c84drpzkjpz3fmpmlv448s55hs7z6q-hello.drv'...
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/2v8lwzpy4gwjl06h96av6dj356si93l8-factor
source root is factor
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase

Restarts were invoked adding vocabularies to the search path.
To avoid doing this in the future, add the following forms
at the top of the source file:

USING: command-line io io.backend io.directories
io.directories.unix io.encodings.utf8 io.files io.pathnames
kernel namespaces sequences system tools.deploy
tools.deploy.backend tools.deploy.config vocabs.loader ;
IN: deploy-me

{
    "/nix/store/dhnk6lb8ir25sbkpwwd44q2k4gsc926b-factor-lang-env-0..."
    "-staging"
    "-no-user-init"
    "-pic=0"
    "-output-image=/build/.cache/factor/staging.math.unix-x86.64.i..."
    "-include=math"
    "-i=/nix/store/dhnk6lb8ir25sbkpwwd44q2k4gsc926b-factor-lang-en..."
    "-resource-path=/nix/store/dhnk6lb8ir25sbkpwwd44q2k4gsc926b-fa..."
    "-run=tools.deploy.restage"
}
*** Stage 2 early init... done
Loading resource:basis/bootstrap/stage2.factor
Loading resource:basis/command-line/command-line.factor
stage2: deployment mode
* Loading the math component
Loading resource:basis/bootstrap/math/math.factor
Loading resource:basis/math/complex/complex.factor
Loading resource:basis/math/functions/functions.factor
Loading resource:basis/math/bits/bits.factor
Loading resource:basis/math/constants/constants.factor
Loading resource:basis/math/libm/libm.factor
Loading resource:basis/alien/c-types/c-types.factor
Loading resource:basis/cpu/architecture/architecture.factor
Loading resource:basis/delegate/delegate.factor
Loading resource:basis/alien/syntax/syntax.factor
Loading resource:basis/alien/enums/enums.factor
Loading resource:basis/alien/libraries/libraries.factor
Loading resource:basis/compiler/errors/errors.factor
Loading resource:basis/alien/libraries/unix/unix.factor
Loading resource:basis/alien/parser/parser.factor
Loading resource:basis/alien/arrays/arrays.factor
Loading resource:basis/prettyprint/custom/custom.factor
Core bootstrap completed in 0 minutes and 1 seconds.
User bootstrap completed in 0 minutes and 1 seconds.
Bootstrapping is complete.
Now, you can run Factor:
/nix/store/dhnk6lb8ir25sbkpwwd44q2k4gsc926b-factor-lang-env-0.101/lib/factor/.factor-wrapped -i=/build/.cache/factor/staging.math.unix-x86.64.image
Loading resource:basis/bootstrap/finish-staging.factor
{
    "/nix/store/dhnk6lb8ir25sbkpwwd44q2k4gsc926b-factor-lang-env-0..."
    "-staging"
    "-no-user-init"
    "-pic=0"
    "-output-image=/build/.cache/factor/staging.math-threads.unix-..."
    "-include=math threads"
    "-i=/build/.cache/factor/staging.math.unix-x86.64.image"
    "-resource-path=/nix/store/dhnk6lb8ir25sbkpwwd44q2k4gsc926b-fa..."
    "-run=tools.deploy.restage"
}
Loading resource:basis/tools/deploy/restage/restage.factor
* Loading the math component
* Loading the threads component
Loading resource:basis/bootstrap/threads/threads.factor
Loading resource:basis/threads/threads.factor
Loading resource:basis/boxes/boxes.factor
Loading resource:basis/deques/deques.factor
Loading resource:basis/dlists/dlists.factor
Loading resource:basis/search-deques/search-deques.factor
Loading resource:basis/heaps/heaps.factor
Loading resource:basis/io/thread/thread.factor
{
    "/nix/store/dhnk6lb8ir25sbkpwwd44q2k4gsc926b-factor-lang-env-0..."
    "-staging"
    "-no-user-init"
    "-pic=0"
    "-output-image=/build/.cache/factor/staging.math-threads-compi..."
    "-include=math threads compiler"
    "-i=/build/.cache/factor/staging.math-threads.unix-x86.64.image"
    "-resource-path=/nix/store/dhnk6lb8ir25sbkpwwd44q2k4gsc926b-fa..."
    "-run=tools.deploy.restage"
}
* Loading the math component
* Loading the threads component
* Loading the compiler component
Loading resource:basis/bootstrap/compiler/compiler.factor
Loading resource:basis/libc/libc.factor
Loading resource:basis/alien/destructors/destructors.factor
Loading resource:basis/functors/functors.factor
Loading resource:basis/functors/backend/backend.factor
Loading resource:basis/io/streams/string/string.factor
Loading resource:basis/present/present.factor
Loading resource:basis/libc/linux/linux.factor
Loading resource:basis/compiler/compiler.factor
Loading resource:basis/compiler/cfg/cfg.factor
Loading resource:basis/compiler/cfg/stack-frame/stack-frame.factor
Loading resource:basis/compiler/cfg/builder/builder.factor
Loading resource:basis/compiler/cfg/builder/blocks/blocks.factor
Loading resource:basis/compiler/cfg/instructions/instructions.factor
Loading resource:basis/compiler/cfg/instructions/syntax/syntax.factor
Loading resource:basis/compiler/cfg/registers/registers.factor
Loading resource:basis/compiler/cfg/stacks/local/local.factor
Loading resource:basis/compiler/cfg/parallel-copy/parallel-copy.factor
Loading resource:basis/compiler/cfg/ssa/destruction/leaders/leaders.factor
Loading resource:basis/compiler/utilities/utilities.factor
Loading resource:basis/compiler/cfg/utilities/utilities.factor
Loading resource:basis/compiler/cfg/rpo/rpo.factor
Loading resource:basis/compiler/cfg/comparisons/comparisons.factor
Loading resource:basis/compiler/cfg/hats/hats.factor
Loading resource:basis/compiler/constants/constants.factor
Loading resource:basis/literals/literals.factor
Loading resource:basis/compiler/cfg/stacks/stacks.factor
Loading resource:basis/biassocs/biassocs.factor
Loading resource:basis/compiler/cfg/stacks/finalize/finalize.factor
Loading resource:basis/compiler/cfg/stacks/global/global.factor
Loading resource:basis/compiler/cfg/dataflow-analysis/dataflow-analysis.factor
Loading resource:basis/compiler/cfg/predecessors/predecessors.factor
Loading resource:basis/compiler/tree/tree.factor
Loading resource:basis/stack-checker/visitor/visitor.factor
Loading resource:basis/compiler/cfg/builder/alien/alien.factor
Loading resource:basis/classes/struct/struct.factor
Loading resource:basis/alien/data/data.factor
Loading resource:basis/stack-checker/dependencies/dependencies.factor
Loading resource:basis/classes/struct/bit-accessors/bit-accessors.factor
Loading resource:basis/math/bitwise/bitwise.factor
Loading resource:basis/specialized-arrays/specialized-arrays.factor
Loading resource:basis/math/vectors/vectors.factor
Loading resource:basis/grouping/grouping.factor
Loading resource:basis/math/vectors/ranges/ranges.factor
Loading resource:basis/vocabs/generated/generated.factor
Loading resource:basis/combinators/smart/smart.factor
Loading resource:basis/sequences/generalizations/generalizations.factor
Loading resource:basis/sequences/padded/padded.factor
Loading resource:basis/stack-checker/stack-checker.factor
Loading resource:basis/stack-checker/backend/backend.factor
Loading resource:basis/stack-checker/errors/errors.factor
Loading resource:basis/stack-checker/recursive-state/recursive-state.factor
Loading resource:basis/stack-checker/recursive-state/tree/tree.factor
Loading resource:basis/stack-checker/state/state.factor
Loading resource:basis/stack-checker/values/values.factor
Loading resource:basis/stack-checker/inlining/inlining.factor
Loading resource:basis/hints/hints.factor
Loading resource:basis/stack-checker/known-words/known-words.factor
Loading resource:basis/stack-checker/alien/alien.factor
Loading resource:basis/stack-checker/branches/branches.factor
Loading resource:basis/stack-checker/transforms/transforms.factor
Loading resource:basis/stack-checker/row-polymorphism/row-polymorphism.factor
Loading resource:basis/stack-checker/visitor/dummy/dummy.factor
Loading resource:basis/compiler/cfg/builder/alien/boxing/boxing.factor
Loading resource:basis/compiler/cfg/builder/alien/params/params.factor
Loading resource:basis/compiler/cfg/intrinsics/allot/allot.factor
Loading resource:basis/compiler/tree/propagation/info/info.factor
Loading resource:basis/compiler/tree/propagation/copy/copy.factor
Loading resource:basis/compiler/tree/def-use/def-use.factor
Loading resource:basis/compiler/tree/combinators/combinators.factor
Loading resource:basis/math/intervals/intervals.factor
Loading resource:basis/compiler/cfg/finalization/finalization.factor
Loading resource:basis/compiler/cfg/build-stack-frame/build-stack-frame.factor
Loading resource:basis/compiler/cfg/linearization/linearization.factor
Loading resource:basis/compiler/cfg/loop-detection/loop-detection.factor
Loading resource:basis/compiler/cfg/gc-checks/gc-checks.factor
Loading resource:basis/compiler/cfg/linear-scan/linear-scan.factor
Loading resource:basis/compiler/cfg/linear-scan/allocation/allocation.factor
Loading resource:basis/compiler/cfg/linear-scan/allocation/spilling/spilling.factor
Loading resource:basis/compiler/cfg/linear-scan/allocation/splitting/splitting.factor
Loading resource:basis/compiler/cfg/linear-scan/allocation/state/state.factor
Loading resource:basis/compiler/cfg/linear-scan/live-intervals/live-intervals.factor
Loading resource:basis/binary-search/binary-search.factor
Loading resource:basis/compiler/cfg/def-use/def-use.factor
Loading resource:basis/compiler/cfg/linear-scan/ranges/ranges.factor
Loading resource:basis/compiler/cfg/liveness/liveness.factor
Loading resource:basis/linked-assocs/linked-assocs.factor
Loading resource:basis/compiler/cfg/linear-scan/assignment/assignment.factor
Loading resource:basis/compiler/cfg/renaming/functor/functor.factor
Loading resource:basis/compiler/cfg/linear-scan/numbering/numbering.factor
Loading resource:basis/compiler/cfg/linear-scan/resolve/resolve.factor
Loading resource:basis/compiler/cfg/representations/representations.factor
Loading resource:basis/compiler/cfg/representations/coalescing/coalescing.factor
Loading resource:basis/disjoint-sets/disjoint-sets.factor
Loading resource:basis/compiler/cfg/representations/peephole/peephole.factor
Loading resource:basis/compiler/cfg/representations/rewrite/rewrite.factor
Loading resource:basis/compiler/cfg/representations/conversion/conversion.factor
Loading resource:basis/compiler/cfg/representations/preferred/preferred.factor
Loading resource:basis/compiler/cfg/representations/selection/selection.factor
Loading resource:basis/compiler/cfg/save-contexts/save-contexts.factor
Loading resource:basis/compiler/cfg/ssa/destruction/destruction.factor
Loading resource:basis/compiler/cfg/dominance/dominance.factor
Loading resource:basis/compiler/cfg/ssa/cssa/cssa.factor
Loading resource:basis/compiler/cfg/ssa/destruction/coalescing/coalescing.factor
Loading resource:basis/compiler/cfg/ssa/interference/interference.factor
Loading resource:basis/compiler/cfg/ssa/interference/live-ranges/live-ranges.factor
Loading resource:basis/sorting/specification/specification.factor
Loading resource:basis/compiler/cfg/stacks/clearing/clearing.factor
Loading resource:basis/compiler/cfg/stacks/padding/padding.factor
Loading resource:basis/compiler/cfg/write-barrier/write-barrier.factor
Loading resource:basis/compiler/cfg/optimizer/optimizer.factor
Loading resource:basis/compiler/cfg/alias-analysis/alias-analysis.factor
Loading resource:basis/compiler/cfg/block-joining/block-joining.factor
Loading resource:basis/compiler/cfg/branch-splitting/branch-splitting.factor
Loading resource:basis/compiler/cfg/renaming/renaming.factor
Loading resource:basis/compiler/cfg/copy-prop/copy-prop.factor
Loading resource:basis/compiler/cfg/dce/dce.factor
Loading resource:basis/compiler/cfg/ssa/construction/construction.factor
Loading resource:basis/compiler/cfg/ssa/construction/tdmsc/tdmsc.factor
Loading resource:basis/bit-sets/bit-sets.factor
Loading resource:basis/bit-arrays/bit-arrays.factor
Loading resource:basis/endian/endian.factor
Loading resource:basis/compiler/cfg/tco/tco.factor
Loading resource:basis/compiler/cfg/useless-conditionals/useless-conditionals.factor
Loading resource:basis/compiler/cfg/value-numbering/value-numbering.factor
Loading resource:basis/sequences/deep/deep.factor
Loading resource:basis/compiler/cfg/value-numbering/alien/alien.factor
Loading resource:basis/compiler/cfg/value-numbering/graph/graph.factor
Loading resource:basis/compiler/cfg/value-numbering/math/math.factor
Loading resource:basis/compiler/cfg/value-numbering/folding/folding.factor
Loading resource:basis/compiler/cfg/value-numbering/rewrite/rewrite.factor
Loading resource:basis/compiler/cfg/value-numbering/comparisons/comparisons.factor
Loading resource:basis/compiler/cfg/value-numbering/expressions/expressions.factor
Loading resource:basis/compiler/cfg/value-numbering/misc/misc.factor
Loading resource:basis/compiler/cfg/value-numbering/slots/slots.factor
Loading resource:basis/compiler/codegen/codegen.factor
Loading resource:basis/compiler/codegen/gc-maps/gc-maps.factor
Loading resource:basis/compiler/codegen/relocation/relocation.factor
Loading resource:basis/compiler/codegen/labels/labels.factor
Loading resource:basis/compiler/crossref/crossref.factor
Loading resource:basis/compiler/tree/builder/builder.factor
Loading resource:basis/compiler/tree/optimizer/optimizer.factor
Loading resource:basis/compiler/tree/recursive/recursive.factor
Loading resource:basis/compiler/tree/normalization/normalization.factor
Loading resource:basis/compiler/tree/normalization/introductions/introductions.factor
Loading resource:basis/compiler/tree/normalization/renaming/renaming.factor
Loading resource:basis/compiler/tree/propagation/propagation.factor
Loading resource:basis/compiler/tree/propagation/branches/branches.factor
Loading resource:basis/compiler/tree/propagation/constraints/constraints.factor
Loading resource:basis/compiler/tree/propagation/nodes/nodes.factor
Loading resource:basis/compiler/tree/propagation/simple/simple.factor
Loading resource:basis/compiler/tree/propagation/inlining/inlining.factor
Loading resource:basis/math/partial-dispatch/partial-dispatch.factor
Loading resource:basis/compiler/tree/propagation/slots/slots.factor
Loading resource:basis/compiler/tree/propagation/call-effect/call-effect.factor
Loading resource:basis/compiler/tree/propagation/known-words/known-words.factor
Loading resource:basis/compiler/tree/comparisons/comparisons.factor
Loading resource:basis/compiler/tree/propagation/recursive/recursive.factor
Loading resource:basis/compiler/tree/propagation/transforms/transforms.factor
Loading resource:basis/compiler/tree/cleanup/cleanup.factor
Loading resource:basis/compiler/tree/escape-analysis/escape-analysis.factor
Loading resource:basis/compiler/tree/escape-analysis/allocations/allocations.factor
Loading resource:basis/compiler/tree/escape-analysis/nodes/nodes.factor
Loading resource:basis/compiler/tree/escape-analysis/recursive/recursive.factor
Loading resource:basis/compiler/tree/escape-analysis/branches/branches.factor
Loading resource:basis/compiler/tree/escape-analysis/simple/simple.factor
Loading resource:basis/compiler/tree/escape-analysis/check/check.factor
Loading resource:basis/compiler/tree/tuple-unboxing/tuple-unboxing.factor
Loading resource:basis/compiler/tree/identities/identities.factor
Loading resource:basis/compiler/tree/dead-code/dead-code.factor
Loading resource:basis/compiler/tree/dead-code/branches/branches.factor
Loading resource:basis/columns/columns.factor
Loading resource:basis/compiler/tree/dead-code/liveness/liveness.factor
Loading resource:basis/compiler/tree/dead-code/simple/simple.factor
Loading resource:basis/compiler/tree/dead-code/recursive/recursive.factor
Loading resource:basis/compiler/tree/modular-arithmetic/modular-arithmetic.factor
Loading resource:basis/compiler/tree/def-use/simplified/simplified.factor
Loading resource:basis/compiler/tree/late-optimizations/late-optimizations.factor
Loading resource:basis/compiler/tree/finalization/finalization.factor
Loading resource:basis/compiler/tree/checker/checker.factor
Loading resource:basis/compiler/threads/threads.factor
Loading resource:basis/cpu/x86/64/64.factor
Loading resource:basis/compiler/cfg/intrinsics/intrinsics.factor
Loading resource:basis/compiler/cfg/intrinsics/alien/alien.factor
Loading resource:basis/compiler/cfg/intrinsics/fixnum/fixnum.factor
Loading resource:basis/compiler/cfg/intrinsics/float/float.factor
Loading resource:basis/compiler/cfg/intrinsics/misc/misc.factor
Loading resource:basis/vm/vm.factor
Loading resource:basis/compiler/cfg/intrinsics/slots/slots.factor
Loading resource:basis/compiler/cfg/intrinsics/strings/strings.factor
Loading resource:basis/cpu/x86/x86.factor
Loading resource:basis/cpu/x86/assembler/assembler.factor
Loading resource:basis/cpu/x86/assembler/operands/operands.factor
Loading resource:basis/cpu/x86/assembler/syntax/syntax.factor
Loading resource:basis/cpu/x86/features/features.factor
Loading resource:basis/cpu/x86/64/unix/unix.factor
Checking for multimedia extensions... SSE4.2 detected
Loading resource:basis/cpu/x86/sse/sse.factor
Building with POPCNT support

Compiling.................................................................................................................................................................................................................................................................................................................................................................................................................................................................................. done
Loading resource:basis/io/streams/byte-array/fast/fast.factor
{
    "/nix/store/dhnk6lb8ir25sbkpwwd44q2k4gsc926b-factor-lang-env-0..."
    "-staging"
    "-no-user-init"
    "-pic=0"
    "-output-image=/build/.cache/factor/staging.math-threads-compi..."
    "-include=math threads compiler io"
    "-i=/build/.cache/factor/staging.math-threads-compiler.unix-x8..."
    "-resource-path=/nix/store/dhnk6lb8ir25sbkpwwd44q2k4gsc926b-fa..."
    "-run=tools.deploy.restage"
}
* Loading the math component
* Loading the threads component
* Loading the compiler component
* Loading the io component
Loading resource:basis/bootstrap/io/io.factor
Loading resource:basis/io/backend/unix/linux/linux.factor
Loading resource:basis/io/files/unix/unix.factor
Loading resource:basis/environment/environment.factor
Loading resource:basis/environment/unix/unix.factor
Loading resource:basis/alien/utilities/utilities.factor
Loading resource:basis/unix/ffi/ffi.factor
Loading resource:basis/unix/time/time.factor
Loading resource:basis/unix/types/types.factor
Loading resource:basis/unix/types/linux/linux.factor
Loading resource:basis/unix/ffi/linux/linux.factor
Loading resource:basis/io/backend/unix/unix.factor
Loading resource:basis/io/backend/unix/multiplexers/multiplexers.factor
Loading resource:basis/io/buffers/buffers.factor
Loading resource:basis/typed/typed.factor
Loading resource:basis/io/ports/ports.factor
Loading resource:basis/io/timeouts/timeouts.factor
Loading resource:basis/io/streams/null/null.factor
Loading resource:basis/timers/timers.factor
Loading resource:basis/calendar/calendar.factor
Loading resource:basis/math/statistics/statistics.factor
Loading resource:basis/calendar/unix/unix.factor
Loading resource:basis/unix/unix.factor
Loading resource:basis/calendar/threads/threads.factor
Loading resource:basis/unix/signals/signals.factor
Loading resource:basis/unix/stat/stat.factor
Loading resource:basis/unix/stat/linux/linux.factor
Loading resource:basis/unix/stat/linux/64/64.factor
Loading resource:basis/io/backend/unix/multiplexers/epoll/epoll.factor
Loading resource:basis/unix/linux/epoll/epoll.factor
{
    "hello/hello.out"
    "-pic=0"
    "-i=/build/.cache/factor/staging.math-threads-compiler-io.unix..."
    "-vocab-manifest-out=/build/factor-temp/vocab-manifest-hello"
    "-deploy-vocab=hello"
    "-deploy-config=/build/factor-temp/deploy-config-hello"
    "-output-image=/build/factor-temp/hello.image"
    "-resource-path=/nix/store/dhnk6lb8ir25sbkpwwd44q2k4gsc926b-fa..."
    "-run=tools.deploy.shaker"
}
Loading resource:basis/tools/deploy/shaker/shaker.factor
Loading resource:basis/tools/deploy/config/config.factor
Deploying hello...
Loading /build/factor-temp/deploy-config-hello
Loading /build/factor/hello/hello.factor
Writing vocabulary manifest to /build/factor-temp/vocab-manifest-hello
Preparing deployed libraries
Stripping manual memory management debug code
Stripping destructor debug code
Stripping stack effect checking from call( and execute(
Stripping specialized arrays
Stripping startup hooks
Stripping C I/O
Stripping default methods
Stripping compiler classes
Finding megamorphic caches
Stripping globals
Compressing objects
Compressing quotations
Stripping word properties
Stripping symbolic word definitions
Stripping word names
Clearing memoized word caches
Clearing megamorphic caches
Saving final image
buildPhase completed in 5 minutes 34 seconds
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/qaq2y3v32mza8vnsqwa3sk83mwsnaw8v-hello
shrinking /nix/store/qaq2y3v32mza8vnsqwa3sk83mwsnaw8v-hello/lib/factor/hello/hello.out
shrinking /nix/store/qaq2y3v32mza8vnsqwa3sk83mwsnaw8v-hello/bin/hello
checking for references to /build/ in /nix/store/qaq2y3v32mza8vnsqwa3sk83mwsnaw8v-hello...
patching script interpreter paths in /nix/store/qaq2y3v32mza8vnsqwa3sk83mwsnaw8v-hello
stripping (with command strip and flags -S -p) in /nix/store/qaq2y3v32mza8vnsqwa3sk83mwsnaw8v-hello/lib /nix/store/qaq2y3v32mza8vnsqwa3sk83mwsnaw8v-hello/bin
```
### Additional context

Logs are for the "reproducible" snippets above and not the test in Nixpkgs.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/j09c6s8p6jnf5sd0wvnfj96hivzixb3n-source`

### Notify maintainers

From #573955, sorry!

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576467
