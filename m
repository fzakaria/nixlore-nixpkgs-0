From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] cuda: document compiler roles and installed integration interfaces
Date: Fri, 24 Jul 2026 02:02:58 +0000
Message-ID: <545092.patch.e902dab146e7@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/e902dab146e77632cd5cf450cb73de07d785511b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Describe selection, delegation, native interpretation and their inference limits. Keep documented integration entry points aligned with installed consumer interfaces.

Assisted-by: Codex
Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/languages-frameworks/cuda.section.md      |  14 +-
 doc/stdenv/stdenv.chapter.md                  |  47 +++
 pkgs/build-support/wrapper-common/README.md   | 332 +++++++-----------
 .../development/cuda-modules/review/README.md | 113 ++++++
 .../review/fp8-rowwise-runtime.py             | 146 ++++++++
 .../cuda-modules/review/mpi-runtime.py        | 182 ++++++++++
 .../cuda-modules/review/rebuild.nix           | 197 +++++++++++
 .../python-modules/pycuda/README.md           |  52 +++
 8 files changed, 877 insertions(+), 206 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/review/README.md
 create mode 100644 pkgs/development/cuda-modules/review/fp8-rowwise-runtime.py
 create mode 100644 pkgs/development/cuda-modules/review/mpi-runtime.py
 create mode 100644 pkgs/development/cuda-modules/review/rebuild.nix
 create mode 100644 pkgs/development/python-modules/pycuda/README.md

diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
index 5f6d81b6e146..5cb0e6dc51da 100644
--- a/doc/languages-frameworks/cuda.section.md
+++ b/doc/languages-frameworks/cuda.section.md
@@ -499,19 +499,27 @@ propagate the stub RUNPATH cleanup hook automatically. This covers collapsed
 and renamed outputs without requiring a package-level switch.
 
 The deprecated aggregate `cudatoolkit` also follows HOST→TARGET roles, including
-TARGET libraries in its compatibility `lib` output. Build-time compiler users
-must select its BUILD→HOST splice, preferably using `cuda_nvcc` instead.
+TARGET libraries in its compatibility `lib` output using each component’s
+declared `outputLib` (or the conventional `lib` output). Build-time compiler
+users must select its BUILD→HOST splice, preferably using `cuda_nvcc` instead.
 
 #### Installed JIT compilers
 
 An installed application does not activate setup hooks when invoking NVCC.
 The executable wrapper supplies the backend, and its profile supplies TARGET
 CUDART, CRT and CCCL paths on every invocation. Profile accumulators `INCLUDES`,
-`SYSTEM_INCLUDES` and `LIBRARIES` are internal; add dependencies through `-I`,
+`SYSTEM_INCLUDES`, `LIBRARIES` and `NVLINK_FLAGS` are internal; add dependencies through `-I`,
 `-L`, `NVCC_PREPEND_FLAGS` or `NVCC_APPEND_FLAGS`. The caller's PATH and loader
 environment are retained. Propagated inputs do not reconstruct a runtime build
 environment, so applications must provide their other dependencies explicitly.
 
+With a Nix-wrapped backend, host links use that backend's linker policy and
+defaults. NVCC projects caller library search paths from the selected roles'
+`NIX_LDFLAGS_BEFORE`, `NIX_LDFLAGS` and `NIX_LDFLAGS_AFTER`, in that order,
+into its device-only `NVLINK_FLAGS` channel. Native NVCC places these extra paths
+after explicit NVCC paths and SDK defaults. To select an alternative SDK library,
+use an explicit NVCC `-L` option or override the corresponding packaged component.
+
 CUDART's pkg-config metadata and NVCC share a default runtime driver search
 path: the selected compatibility driver, when available, then the NixOS driver
 directory. With a Nix-wrapped backend, NVCC passes this fallback after explicit
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 24ebe31d45f4..68cc4113623a 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -789,6 +789,9 @@ If this is undesirable, set this variable to true.  It is automatically set to t
 
 By default, when cross compiling, the configure script has `--build=...` and `--host=...` passed. Packages can instead pass `[ "build" "host" "target" ]` or a subset to control exactly which platform flags are passed. Compilers and other tools can use this to also pass the target platform. [^footnote-stdenv-build-time-guessing-impurity]
 
+The Meson adapter also uses `"target"` to request distinct `target_machine` metadata.
+Otherwise Meson's target machine defaults to HOST; an ordinary BUILD tool does not enter cross mode merely because its enclosing stage has a different TARGET.
+
 ##### `preConfigure` {#var-stdenv-preConfigure}
 
 Hook executed at the start of the configure phase.
@@ -1524,6 +1527,50 @@ The CC Wrapper wraps a C toolchain for a bunch of miscellaneous purposes. Specif
 
 Dependency finding is undoubtedly the main task of the CC Wrapper. This works just like the Bintools Wrapper, except that any `include` subdirectory of any relevant dependency is added to `NIX_CFLAGS_COMPILE`. The setup hook itself contains elaborate comments describing the exact mechanism by which this is accomplished.
 
+Dependency roles describe uses, even when their platforms are equal. A wrapper activated for several roles combines their inputs in role-major order; invoking the same executable through `CC_FOR_BUILD` instead of `CC` does not select a different role.
+Build systems requiring separate environments must preserve those contexts explicitly. Without `strictDeps`, dependency collection crosses role boundaries for compatibility; later selection cannot undo that mixing.
+
+A public compiler wrapper starts a **fresh invocation**, selecting its own active role inputs and toolchain defaults. A **continuation** reuses an already selected policy and interprets the actual child operation without adding defaults again.
+Caller flag variables, including salted inputs, remain unchanged. Ordered inputs retain their order, boolean inputs combine by disjunction, and singular inputs must agree across active roles, distinguishing unset from explicitly empty values.
+The selected policy uses the private `wrapper_` namespace. Delegation exports it; receivers remove its export attributes before running hooks. A fresh invocation clears inherited policy before hooks run.
+
+Toolchain defaults travel with the executable in `nix-support`, so they also apply outside stdenv, including JIT compilation. Applications must supply their additional dependency paths themselves.
+Libc defaults and C++ header/runtime policy remain separate from explicit caller flags so each compiler job can apply its own suppression and language rules. GNAT compiler jobs deliberately select no C include defaults.
+Opaque `NIX_CXXSTDLIB_COMPILE` and `NIX_CXXSTDLIB_LINK` arguments apply to the C++ driver personality: `gcc -x c++` does not acquire them, while `g++ -x c` retains them.
+Caller flag channels apply to the whole invocation and must be valid for all its jobs; use separate invocations for incompatible per-language options.
+
+For raw executables advertising the native primary-argument interface, the compiler's parser interprets the request before conditional default/link flags and late hooks are inserted. These later additions do not recursively select another policy.
+Options and their operands must therefore be supplied together in a parseable primary request. An explicit caller frontend entry bypasses compiler/linker argument contributions while retaining the selected SDK environment; introducing frontend entry through policy is rejected.
+Native execution retains raw argument groups and native response-file grammar. Response files may be read again after hooks; their contents and unresolved `@file` tokens are not frozen by initial interpretation.
+Framed Clang requires regular response/configuration files; one-shot inputs such as FIFO responses and piped `@/dev/stdin` must first be written to a regular file. Ordinary source stdin and `@/dev/stdin` redirected from a regular file remain supported.
+Capability belongs to the exact raw executables declared by the constructor. External/bootstrap compilers and dynamic launchers such as ccache retain legacy interpretation, including earlier purity and no-native filtering.
+Native filtering operates on expanded caller arguments, including final hook changes. Clang also preserves caller ownership through supported scoped and frontend forwarding channels; arbitrary config/spec/plugin transformations do not acquire a general provenance guarantee. Native option grammar does not translate opaque GNU flag channels for CL, Flang or DXC; callers must supply policy compatible with the selected personality.
+
+Mutable support-file groups are opaque arguments: `-nostdinc` omits the libc group, `-nostdinc`/`-nostdinc++` omit the C++ compile group, and `-nostdlib` omits the C++ link group.
+Other suppression options retain these opaque additions while the native compiler applies its own rules to selected header/runtime providers. Options forwarded as operands do not suppress whole groups accidentally.
+On non-Android Linux, patched GCC 14+ and Clang 19–23 bind selected default-header providers while preserving native language selection, suppression, search ordering, system-header classification and `#include_next` behavior.
+These bindings use original provider paths rather than a synthetic header tree. Compiler-specific details, multilib bindings and the distinction between explicit paths and defaults are described in the [wrapper design](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/wrapper-common/README.md).
+
+Compiler and linker interfaces differ. The compiler delegates a **link continuation** carrying selected linker inputs and the mode for which it rendered main linker flags. The linker renders those inputs if the compiler did not, while applying remaining hardening, trailing flags, emulation, RPATH discovery and platform policy. Compiler-only conditional channels are not selected again.
+Custom launchers starting independent public linker invocations beneath that driver must unset `NIX_WRAPPER_OPERATION` for those invocations, preserving it for the driver's intended linker job. The environment record alone cannot distinguish these jobs.
+Native primary interpretation reports the parsed driver's `dynamic`, `static` or `static-pie` option policy, including ordinary caller response files. This metadata does not require observing lowered linker jobs and does not determine final ELF layout. Link-policy rendering retains the compatibility scan for literal `-static`/`-static-pie` tokens in its visible flag channels; legacy drivers use that scan for caller arguments too. A link continuation reuses the compiler's rendered mode rather than reclassifying lowered linker arguments or removing flags by value.
+Modes hidden in conditional compiler-policy responses/configurations, arbitrary link specs or late hooks can leave earlier loader/RPATH policy unchanged. Linker scripts, final emulation and tool built-in defaults can also produce incompatible runtime policy. These remaining limits are separate from role transport and header selection; response files are not rewritten. See the [wrapper design](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/wrapper-common/README.md#remaining-link-policy-limits) for details.
+
+Multi-job drivers delegate through prepared `nix-support/compiler` and `nix-support/linker` entries, supplying selected policy, a raw executable and its arguments. Available response-file helpers expand delegated arguments; bootstrap configurations may omit them.
+An executable path or `orig-cc` does not establish a prepared interface. Opaque executables receive materialized arguments/environment and may apply additional policy of their own.
+GNAT preserves each delegated program's operation. Swift-generated Clang driver jobs start fresh through the adjacent public wrapper; its Clang importer reads the adjacent compiler's provider configuration, while lowered cc1 jobs do not repeat driver interpretation.
+
+The `importerFlags` metadata names files relative to `nix-support`. Its `driver` configuration preserves native default-header suppression and standard-library choice only with matching patched Clang driver APIs; pass it through `--config` so explicit arguments take precedence.
+Its `libc` and `cxx` files expose explicit provider paths for path-based consumers such as `CPATH`; they do not acquire default suppression or switch with an independent `-stdlib` selection.
+These importer files remain customizable; `cc-cflags` is a separate consumer input. Arbitrary compiler-only additions to `libc-cflags` are not translated for other interpreters.
+
+Tools consuming environment variables directly receive effective values at execution, including `PKG_CONFIG_PATH` and the selected Darwin `SDKROOT`. Original caller values are retained separately so later fresh invocations can change roles while preserving intervening edits.
+An edited projected value becomes the next invocation's complete caller input; appending to it also retains any toolchain paths already in that value.
+Assigning the last projected value again is indistinguishable from leaving it unchanged; salted inputs provide an unambiguous override. `SDKROOT` is an output of SDK selection, not its input.
+The SDK environment is installed before hooks; later hook edits reach the tool and post-link hooks. The private prepared-state encoding does not reconstruct inputs from older exported `FLAGS_SET` caches.
+
+See the [compiler and linker wrapper design](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/wrapper-common/README.md) for native capability gates, argument interpretation, resource bindings, delegation details and remaining limits.
+
 Similarly, the CC Wrapper follows the Bintools Wrapper in defining standard environment variables with the names of the tools it wraps, for the same reasons described above. Importantly, while it includes a `cc` symlink to the c compiler for portability, the `CC` will be defined using the compiler’s “real name” (i.e. `gcc` or `clang`). This helps lousy build systems that inspect on the name of the compiler rather than run it.
 
 Here are some more packages that provide a setup hook. Since the list of hooks is extensible, this is not an exhaustive list. The mechanism is only to be used as a last resort, so it might cover most uses.
diff --git a/pkgs/build-support/wrapper-common/README.md b/pkgs/build-support/wrapper-common/README.md
index 55cc52aa6330..3ecc22025381 100644
--- a/pkgs/build-support/wrapper-common/README.md
+++ b/pkgs/build-support/wrapper-common/README.md
@@ -17,10 +17,10 @@ Implementation status:
   [Native capability](#native-capability).
 - A native linker prototype was reviewed and withdrawn; see
   [Consequences for in-progress work](#consequences-for-in-progress-work).
-- The [generic contract](#decision-generic-contract-native-refinement) is
-  accepted. Link-mode refinement uses compiler job observation and final classification
-  in the ld-wrapper. Language and header-suppression interpretation still differ
-  between native-capable and legacy drivers.
+- Role selection and policy transport apply to native-capable and legacy drivers.
+  Native primary interpretation and default-header bindings refine that shared
+  mechanism. Link policy uses primary option metadata and the compatibility
+  scan described under [Link-mode policy](#link-mode-policy).
 
 Implementation status is separate from producer acceptance; the linked CUDA
 integration review records exact builds, bounded controls and pending checks.
@@ -46,7 +46,7 @@ Part of the policy is conditional on the operation:
 Applying that part correctly requires knowing what the invocation does, which is
 defined by each driver's own argument grammar.
 
-The previous design failed in three ways:
+The previous design had two problems addressed here:
 
 1. **It mutated caller inputs.** `add-flags.sh` prepended toolchain defaults to
    the caller's variables and exported `NIX_CC_WRAPPER_FLAGS_SET_<salt>`. A
@@ -55,9 +55,11 @@ The previous design failed in three ways:
 2. **It classified invocations approximately.** A shell `case` scan over the
    arguments misreads option operands (`-o -c`), quoting inside response files,
    forwarded options (`-Wp,-nostdinc`), and driver modes supplied through policy.
-3. **It decided link-mode policy too early.** `-static-pie` inside a response
-   file in `NIX_CFLAGS_LINK` still received a dynamic loader, producing an
-   executable with `PT_INTERP` that crashes.
+
+Link-mode policy has a separate, inherited limit: modes hidden in conditional
+compiler-policy response files or introduced after policy selection can receive
+incompatible loader or RPATH flags. The primary interface does not determine
+final linker output, and this work does not repair that general problem.
 
 ## Constraints
 
@@ -76,7 +78,8 @@ Any design must satisfy all of these:
 - **Valid invocations stay transparent.** Argument order, response-file grammar,
   query output (`-print-*`, `-v`, `-dumpmachine`), exit status and the absence of
   new diagnostics under `-Werror` must match the raw driver, apart from the
-  intended policy.
+  intended policy. Native framing requires repeatable driver inputs as
+  described under [Primary interpretation and execution](#primary-interpretation-and-execution).
 - **Roles are not visible in arguments.** One executable can serve BUILD and
   HOST; invoking it through `CC_FOR_BUILD` does not identify a role.
 - **Delegation must not lose or duplicate policy.** Multi-job drivers (NVCC,
@@ -143,16 +146,19 @@ consumer passes them explicitly.
 
 ### Native capability
 
-A compiler package declares `nativePrimaryQuery = "fd-v3"` when its driver
-implements the primary query. The cc-wrapper constructor then lists the exact
+A compiler package declares `nativePrimaryQuery = "fd-v3-link-policy"` when its driver
+implements the primary query including `link_policy`. The older `fd-v3`
+capability does not guarantee that field. The constructor enables the interface
+only for the exact capability above; other values select the legacy path.
+It lists the exact
 raw executables it wraps in `nix-support/native-primary-programs`, one store
 path per line. Capability is keyed by that path, so an override or launcher
 does not inherit it.
 
 | Compiler | Gate | Native interfaces |
 | --- | --- | --- |
-| GCC | ≥ 14, Unix host | primary query (`fd-v3`); `-fdefault-include-map` default-header binding |
-| Clang | 19–23, Unix host | primary query (`fd-v3`); driver default-header table |
+| GCC | ≥ 14, Unix host | primary query; `-fdefault-include-map` default-header binding |
+| Clang | 19–23, Unix host | primary query; driver default-header table |
 
 The default-header bindings apply on non-Android Linux only. The query uses
 `nix-primary-v3` records over `NIX_CC_PRIMARY_ARGS_FD` and
@@ -169,6 +175,15 @@ A conditional channel or a late hook can still change the final native invocatio
 For example, a C invocation with `NIX_CFLAGS_LINK=--driver-mode=g++` and `NIX_CXXSTDLIB_COMPILE=-c` has no consistent recursive choice: selecting the link channel would select C++ compilation, which would remove the link channel.
 The primary interpretation therefore excludes the conditional link channel.
 This describes the requested host operation, not successful execution or every device-packaging job; an archive or CUDA fatbin is not a host image link.
+The query also reports `link_policy=dynamic|static|static-pie` from the primary
+parsed driver options, selecting `static-pie` when that option is present.
+This metadata preserves interpretation
+of ordinary caller response files without adding job construction or decoding
+job output. GCC's existing primary-operation query still walks driver specs
+with command execution suppressed. Specs that depend on files generated by
+those commands can therefore select a different plan during final execution.
+The metadata does not describe conditional
+link channels or final ELF layout.
 
 The primary request must be parseable before conditional default/link fragments and the late hook are inserted.
 An explicit caller frontend entry bypasses compiler/linker argument contributions (the selected SDK environment is retained); introducing a frontend entry through primary policy is rejected rather than discarding that policy.
@@ -176,8 +191,13 @@ Consequently, supplying an option's missing operand only through such a fragment
 The wrapper retains raw caller arguments through hooks and sends ordered argument groups to the native driver for both primary interpretation and final execution.
 Clang first checks the caller's standalone native frontend entry, including caller response files, without reading policy response files or applying their quoting selectors.
 For an ordinary driver entry it interprets the original groups using the combined native response-file grammar; selected C++ compile arguments participate in the subsequent primary interpretation.
+The native handler selects immediate actions for both queries and execution; queries skip the selected action's body.
 Final execution reads the raw groups again, expands response files natively, and positions suffix arguments before a parser-recognized caller `--` boundary.
 These are separate interpretation epochs, not a promise to read each response file once or freeze its contents across hooks.
+Native framing does not preserve the legacy wrapper's support for one-shot response streams such as FIFOs or piped `@/dev/stdin`; write these arguments to a regular response file first.
+Framed Clang requires repeatable regular response/configuration inputs; `@` response inputs also accept the empty null device and its aliases. This differs from raw Clang as well.
+Its guard covers driver preparation, including initial toolchain discovery; final actions and job construction use the ordinary filesystem. GCC retains its native libiberty response and specs readers; nonregular inputs can fail or block without Clang's explicit guard diagnostic.
+Ordinary source stdin is unaffected, as is `@/dev/stdin` redirected from a regular file.
 Native unresolved `@file` fallback remains unchanged: the token can name a literal file or become a response file before final execution.
 Resources needed to parse the primary request must be available then; later changes can change final native behavior but do not retroactively select wrapper policy.
 Purity and no-native filtering operate at the native expanded-argument boundary, including final hook changes. Clang uses the selected mode's native option visibility, including CL, DXC and Flang, rather than rejecting those modes.
@@ -260,37 +280,13 @@ expanded arguments.
 
 ## Decision: generic contract, native refinement
 
-Accepted direction (2026-10-13); the current legacy path above has not yet been replaced:
-
-1. **The contract is generic.** It is defined by mechanisms that every GCC- or
-   Clang-family driver already provides, including vendor forks, prebuilt
-   releases, older versions and the bootstrap compiler.
-2. **Native capability is a refinement.** It may add exactness for the cases
-   listed under [Limits](#limits-of-the-generic-tier), but ordinary invocations
-   must produce the same result with or without it. A compiler override must not
-   silently change wrapper semantics.
-3. **The shell scan should be a last resort**, retained only for compilers that
-   are neither GCC- nor Clang-like.
-
-Rationale:
-
-- The constraints above make patched compilers the exception rather than the
-  rule.
-- Today an override silently switches between two semantic regimes.
-- The patches span GCC 14–16, Clang 19–23 and Swift's LLVM fork, so each
-  release needs a rebase.
-
-### Generic mechanisms
-
-#### Driver observation
-
-The implemented generic refinement observes GCC/Clang link jobs before rendering
-link-mode policy; it does not replace conditional channels with specs or config
-files. Native queries suppress caller output effects, while legacy drivers use
-a bounded `-###` dry run. This normally costs one additional driver execution
-and parses informal job output; the mechanisms and limits are described below.
+Role selection, executable-carried defaults and fresh/prepared delegation share
+one policy transport. Native capability refines primary argument interpretation
+and default-header lookup for the declared executables; other compilers retain
+the legacy path. These paths still differ in argument grammar, purity filtering
+and header suppression. Generic transport does not establish their equivalence.
 
-#### Link-mode policy at the linker
+### Link-mode policy
 
 The compiler and linker have different argument interfaces.
 The compiler renders main linker inputs for the primary operation and binds a
@@ -298,163 +294,93 @@ The compiler renders main linker inputs for the primary operation and binds a
 selected inputs from rendered arguments: if a linker job appears after primary
 interpretation omitted rendering, the linker renders the selected inputs itself.
 Compiler-only conditional channels remain governed by primary interpretation.
-The linker wrapper retains that policy and performs the remaining work: capability-specific hardening, trailing flags, emulation, RPATH discovery, build IDs, and Darwin version handling.
-For an ordinary link, moving already rendered main flags after compiler-generated arguments would change library resolution; skipping all linker processing would lose the remaining policy.
-
-By the time the linker runs, the driver has translated the link mode, whichever
-channel supplied it.
-
-- For `-static-pie`, Clang passes `-static -pie --no-dynamic-linker -z text`.
-- GCC 15.2's built-in spec passes `-Bstatic -pie --no-dynamic-linker -z text`.
-- For `-static`, Clang passes `-static`, and GCC 15.3 and 16.2 for
-  `aarch64-unknown-linux-gnu` pass `-Bstatic`.
-
-The common static-PIE signal is `-pie` together with `--no-dynamic-linker`.
-`-Bstatic` is a per-library toggle, not a property of the entire output. The
-classifier tracks its push/pop state and preceding potentially dynamic library
-inputs; a final `-Bstatic` does not erase a DSO already selected earlier. It
-uses an explicit linker option/operand table and retains the order of output-mode
-and loader selections. The table distinguishes GNU and lld aliases; it does not
-replace either linker's parser.
-
-Compiler observation and execution share raw linker-policy rendering. Genuine
-`-L/…` options retain their compiler-visible search channel (including GCC specs
-matching); other options' operands stay in the linker channel. Linker purity
-filtering and NVCC's device-library projection also preserve these known operand
-boundaries. The linker flavor comes from each wrapper's constructor, with
-recognized executable overrides refined at invocation time.
-Selector scans preserve known driver and linker operand boundaries: an output
-filename such as `-fuse-ld=lld` does not select a different linker.
-
-**Accepted inference limit:** a dynamic-mode `-lfoo` followed by `-Bstatic` may
-have selected a DSO, only an archive, or an unused as-needed library. Without
-resolving linker searches/scripts or executing the linker, the wrapper retains
-dynamic policy conservatively. GNU ld ignores a loader on an actual static
-executable; lld can retain it in this ambiguous case. Explicit earlier DSOs keep
-the loader, while explicit `.a` inputs and `-l:*.a` do not create this ambiguity.
-
-The linkers agree on precedence but not on static output:
-
-- In both lld (`getDynamicLinker`) and GNU ld (`parse_args` in `ld/lexsup.c`),
-  the last of `-dynamic-linker` and `--no-dynamic-linker` wins.
-- Given a loader, GNU ld omits it from a static executable, but lld records it,
-  and the executable crashes.
-- A glibc static PIE with any RPATH crashes at startup. In a static non-PIE
-  executable an RPATH has no effect.
-- Neither linker records a loader in a shared library.
-
-A loader the compiler wrapper passes through `-Wl` reaches the linker after the
-driver's own `--no-dynamic-linker`, so it wins; that is the static-PIE defect.
-The RPATH entries it renders from `NIX_LDFLAGS` have the same problem, and
-stdenv's `setup.sh` adds `-rpath $out/lib` there in every build unless
-`NIX_NO_SELF_RPATH` is set.
-
-**Implemented in the ld-wrapper.** The ld-wrapper classifies the output from
-the ordered arguments it will pass, ignoring the loader the compiler wrapper
-rendered when inferring the mode. This includes fresh BEFORE/MAIN policy and
-trailing AFTER policy in their execution positions.
-
-- On a link continuation, it removes that loader from a static executable, and
-  also the rendered BEFORE/MAIN policy RPATH entries from a static PIE. It
-  matches BEFORE contributions from the front and MAIN contributions from the
-  back, preserving the order of equal caller RPATHs. Alias interpretation
-  follows the declared linker: GNU `-R`/`--just-symbols` denote runtime paths
-  for directories or nonexistent paths, preserving existing symbol files; lld
-  treats `-R` as RPATH even for existing files, and long `--just-symbols` as
-  symbol-file input, retaining missing-file errors. Known `ld.lld`, `ld.bfd`
-  and `ld.gold` overrides select their declared flavor. Unknown explicit linker
-  interfaces skip ambiguous aliases while canonical `-rpath`/`--rpath` policy
-  remains handled. Option-shaped operands remain operands.
-- A fresh invocation, or a continuation without rendered main flags, renders its
-  selected policy for the classified mode.
-- The compiler wrapper's guess (`wrapper_NIX_LINK_TYPE`) now only records what
-  the compiler wrapper rendered.
-
-**Compiler-side observation.** Before rendering the loader and RPATHs, the
-wrapper obtains parsed GCC/Clang link jobs, including modes supplied through
-specs, configurations and response files. This also covers an unwrapped linker.
-Native-capable drivers use the FD-v3 query with private temporary outputs and
-optional `NIX_CC_PRIMARY_SHOW_JOBS=1`; it suppresses caller output effects and
-prints jobs when safe host-only observation is available. Clang declines job
-construction for CUDA/HIP sources and offload, OpenMP or SYCL requests to avoid
-discovery helpers, retaining primary metadata and the compatibility mode scan.
-Older FD-v3 producers without job reporting also retain that scan.
-
-Legacy Clang uses `-###`, redirecting its compilation-database and serialized
-diagnostic outputs into the private observation directory, including options
-hidden in configurations; nonempty `CCC_OVERRIDE_OPTIONS` disables observation
-because it can rewrite away `-###`. Legacy GNU skips observation for known immediate
-logging/truncation effects and opaque response-file inputs. Custom specs can
-have opaque effects which that legacy path cannot sandbox or guarantee equivalent.
-
-The observer decodes complete quoted records, including multiline GCC option
-summaries, without evaluating shell text. For `collect2`, selector recognition
-follows the reported GCC generation, assuming modern behavior if unrecognized,
-while mode classification omits its consumed private
-options; its operand boundaries differ from the final linker's.
-It recognizes link jobs and applies `checkLinkerLinkType` to their lowered arguments. If native
-linker discovery changes the MAIN policy's compiler/linker translation, it
-observes that rendering once more and retains its translation choice for
-execution. This is bounded refinement, not fixed-point iteration: specs can
-make linker selection depend on compiler-visible search paths. For static
-PIE, compiler policy filtering also removes visible forwarded RPATH options in
-`-Wl` and `-Xlinker` forms while retaining unrelated operands and explicit caller arguments.
-
-**Limits.** Unknown drivers, opaque launchers, unsuccessful observations and
-unrecognized job formats retain the compatibility mode scan. Late wrapper hooks
-run after observation and can still change the mode. A wrapped linker sees the
-resulting arguments; an unwrapped linker retains the previously rendered policy.
-This correction does not restore contributions filtered before a hook: changing
-static PIE into another mode requires the hook to supply any newly needed flags.
-An RPATH hidden inside an opaque `NIX_CFLAGS_LINK` `@policy` response file can
-survive even when observation identifies static PIE: the shell sanitizer cannot
-rewrite the raw file using the native response grammar, and the receiving linker
-tracks rendered `NIX_LDFLAGS` contributions rather than that compiler-channel
-file. This limit applies with a wrapped linker too. Response files are not
-rewritten, and explicit caller RPATHs remain the caller's responsibility.
-Observation refines link mode only; it does not replace legacy
-language/header-suppression parsing
-or prove native/legacy equivalence.
-
-### Limits of the generic tier
-
-These still require native cooperation:
-
-- **Replacing the default header providers with native semantics.** This means
-  keeping `-nostdinc` (including `-Wp,-nostdinc`), search-group order,
-  system-header classification and `#include_next` behavior.
-  - Clang has no runtime interface for this.
-  - A GCC spec guarded by `nostdinc` misses `-Wp,-nostdinc`, because the
-    frontend applies that option.
-  - The requirement exists because Nixpkgs selects libc separately from the
-    compiler. Self-contained vendor toolchains find their own headers.
-- **Per-argument provenance through native response-file expansion.** Filtering
-  expanded caller arguments needs native ownership information. Current RPATH
-  cleanup instead matches known rendered policy contributions; it does not track
-  arbitrary provenance through opaque response files or driver transformations.
-
-### Consequences for in-progress work
-
-- **The native linker prototype was withdrawn.** The
-  [pre-rebase design](https://github.com/ConnorBaker/nixpkgs/blob/e58dcdca81f2830a83491cb3f1c9376924d07ddf/pkgs/build-support/wrapper-common/README.md)
-  records its linker/version, multilib and delegation failures. Its all-job origin
-  labels were withdrawn too; current filtering preserves ownership only in the
-  native streams described above.
-- **The legacy shell classification should be replaced** for GCC- and
-  Clang-family drivers by driver-interpreted channels, with or without `-###`.
-- **The native and generic paths must agree on ordinary inputs.** Known
-  divergence: where purity and no-native filtering apply.
-
-### Open questions
-
-- Whether driver-interpreted channels can replace legacy `-###` observation.
-  Nixpkgs' Clang has no driver-conditioned loader, and per-invocation RPATH
-  entries do not fit a packaged specs file; the current implementation uses
-  observation plus the wrapped-linker boundary.
-- How a constructor identifies a GCC- or Clang-family driver. The existing
-  `isGNU` and `isClang` metadata covers Nixpkgs-built compilers; vendor forks
-  need an explicit declaration.
-- Whether each role should get its own executable, so that `CC_FOR_BUILD`
-  selects BUILD policy without relying on the environment.
-- Darwin (ld64) and MinGW, where the native frames' POSIX descriptors are not
-  available.
+The linker wrapper performs the remaining work: capability-specific hardening,
+trailing flags, emulation, RPATH discovery, build IDs and Darwin version handling.
+Moving already rendered main flags after compiler-generated arguments would
+change library resolution; skipping all linker processing would lose this work.
+
+The native query reports primary driver option policy using GCC's existing spec
+predicates after language and self-spec adjustment, or Clang's parsed argument
+list after configuration loading. Ordinary caller response files use the native
+grammar. This is a bounded part of primary interpretation: the query does not
+construct jobs to inspect lowered linker arguments.
+
+For link-policy rendering, the compiler scans BEFORE linker flags, the primary
+policy marker (or legacy caller arguments), conditional compiler link flags and
+main linker flags in that order. The compatibility scan recognizes literal
+`-static` and `-static-pie` tokens; the last recognized token wins. The legacy
+path uses its existing response-file expansion where available. This scan is
+not an option parser and can mistake an option's operand for a mode.
+A link continuation reuses the mode for which the compiler rendered its flags.
+A fresh linker or an unrendered continuation applies the same literal scan to
+its arguments. The linker does not reinterpret lowered `-Bstatic`/`-pie` modes
+or remove a previously rendered loader or RPATH by matching its value.
+
+Raw linker-policy rendering preserves known operand boundaries. Genuine
+`-L/…` options retain their compiler-visible search channel; another option's
+`-L/…` operand stays in the linker channel. Linker purity filtering and NVCC's
+device-library projection use the same bounded option/operand table.
+Compiler-visible `-L` paths precede the driver's built-in search paths;
+forwarding every path only to the linker would change library precedence.
+The table distinguishes declared BFD, gold and lld aliases; recognized raw
+linker overrides can
+select their flavor at the prepared linker boundary. It does not discover a
+different linker selected inside opaque compiler transformations.
+
+For a selected `static-pie` policy, raw policy RPATH filtering handles
+`-rpath`/`--rpath`, including their `=value` forms, without consuming another
+option's operand. Ambiguous `-R`/`--just-symbols` forms remain intact: BFD, gold
+and lld differ, and a compiler-selected linker can differ from the declared
+one before the raw linker boundary is reached. These flags retain the native
+linker's symbol-import or RPATH semantics, including errors and RPATHs that can
+make a glibc static PIE fail at startup. The wrapper does not inspect filesystem
+state to reinterpret them. Opaque compiler channels and response files are not
+translated into a complete linker argument stream.
+Compiler link groups retain the historical, narrower filter for a literal
+`-rpath` and its following token; they are not parsed as raw linker options.
+For example, a compiler's `-include -Rheader.h` remains intact. An operand
+spelled `-rpath` can still be consumed by the historical token filter.
+Forwarded or aliased RPATHs in those opaque compiler groups are outside it.
+
+#### Remaining link-policy limits
+
+These limits are not repaired by the role/header changes:
+
+- A mode introduced in a conditional `NIX_CFLAGS_LINK` response/configuration,
+  an arbitrary link spec or a late hook can leave earlier loader/RPATH policy
+  unchanged. Response files are not rewritten, and conditional channels do not
+  recursively select primary policy.
+- The scan does not determine final ELF program headers. Linker scripts and
+  final emulation can change output layout or ABI independently of the selected
+  wrapper. A script discarding `.interp` can leave RPATHs in a glibc static PIE,
+  causing startup failure. The wrapper's selected loader need not match a
+  different final emulation.
+- Linkers differ when given a loader for a static executable: GNU ld normally
+  omits it, while lld can retain it. A glibc static PIE with RPATHs can fail at
+  startup. Policy selection, including automatic RPATH discovery, does not
+  establish that every transformed link avoids these conditions.
+- Explicit caller RPATHs and compiler/linker built-in defaults retain their own
+  semantics. The wrapper does not trace their provenance or infer which equal
+  argument belongs to a caller, a driver or a policy producer.
+- Selecting a different or unwrapped linker does not supply its target ABI or
+  alias grammar to the compiler wrapper. Constructor metadata is not a promise
+  about arbitrary executable overrides.
+
+### Native cooperation and future changes
+
+Default-header replacement still requires native cooperation to retain frontend
+suppression, native search groups, system-header classification and
+`#include_next`. A GCC driver spec guarded by `nostdinc` misses forwarded
+`-Wp,-nostdinc`; Clang's driver and frontend apply suppression at different
+stages. Binding the original providers is separate from link-mode policy.
+Native caller ownership also supports filtering through response expansion and
+the supported forwarding streams; it does not establish general provenance
+through arbitrary configurations, specs or plugins.
+
+The [pre-rebase design](https://github.com/ConnorBaker/nixpkgs/blob/e58dcdca81f2830a83491cb3f1c9376924d07ddf/pkgs/build-support/wrapper-common/README.md)
+records the withdrawn native linker prototype and its linker/version, multilib
+and delegation failures. Compiler job observation and destructive final-link
+reclassification are also excluded from this implementation. A future change
+to linker defaults needs a separate producer/receiver contract that preserves
+contribution order, public overrides, selected libc and unknown-tool fallback;
+the present transport/header changes do not depend on that work.
diff --git a/pkgs/development/cuda-modules/review/README.md b/pkgs/development/cuda-modules/review/README.md
new file mode 100644
index 000000000000..071530b185c4
--- /dev/null
+++ b/pkgs/development/cuda-modules/review/README.md
@@ -0,0 +1,113 @@
+# CUDA integration validation
+
+Package-owned tests are the permanent regressions. `rebuild.nix` selects a CUDA
+release and platform pair for integration packages, public interfaces and
+compiler regressions. Defaults are CUDA 13.4, an x86-64 builder, an AArch64 HOST
+and SM 121a; `--arg cross false` selects native x86-64 and SM 89.
+
+Use the existing Tribuchet hub's store so it schedules builds on its registered
+workers. These examples select bounded targets before the full integration:
+
+```sh
+nix-build --store ssh-ng://nixos-ext \
+  pkgs/development/cuda-modules/review/rebuild.nix \
+  -A interfaces.cudnn-frontend
+nix-build --store ssh-ng://nixos-ext \
+  pkgs/development/cuda-modules/review/rebuild.nix \
+  -A regressions.nvcc-cmake --arg cudaCapabilities '[ "8.9" ]'
+nix-build --store ssh-ng://nixos-ext \
+  pkgs/development/cuda-modules/review/rebuild.nix -A torch
+```
+
+Run `-A matrix.regressions` for both `--arg cross true` and `--arg cross false`,
+with `--arg cudaCapabilities '[ "8.9" ]'` supported by both CUDA 12.9 and 13.4.
+The matrix shares one Nixpkgs import. Run `-A matrix.interfaces` for both platform
+pairs with their default capabilities; this includes NVPL CMake tests on
+supported hosts and renamed component outputs. `--argstr release 12_9` selects
+an individual release. Test groups retain named child tests.
+
+Compilation, linking and installed execution are separate acceptance stages.
+Cross-built programs must run on HOST; GPU tests require its real driver outside
+the build sandbox. The supported production matrix is Linux x86-64 native and
+x86-64→AArch64. Darwin, FreeBSD and MinGW evaluation or script controls do not
+establish compiler execution. Three distinct platforms are rejected; this is not
+Canadian-cross support.
+
+## Recorded integration acceptance
+
+The branch is based on upstream master `14ebaca18b41`, retaining upstream's
+nvlink wrapper and CUDA 13.5 updates. The default integration fixture is CUDA 13.4.
+
+Ordinary CUDA 13.4 production integration passed through Tribuchet on 2026-11-18:
+native x86-64 selected SM 89, and x86-64→AArch64 selected SM 121a. Both platform
+pairs passed the CUDA 12.9/13.4 regression matrices at SM 89 and public interface
+matrices at their default capabilities. GCC 14/16 and Clang 21 passed full native
+wrapper suites, including Clang with libstdc++ and libc++.
+
+Installed RTX 4090 and GB10 checks passed package identity, CPU dot/CSR,
+C++/CUDA extension JIT, GPU CSR and Triton AXPY; GB10 also passed FP8 rowwise
+numerical checks. Each host passed MAGMA dense (82 numerical rows) and sparse
+(260 API checks), MPI C/C++/Fortran and device-buffer checks, NVSHMEM put/get and
+atomics, and PyCUDA managed-memory and dynamic child-kernel checks. NVSHMEM used
+one PE; these checks do not establish multi-node, RDMA or CUDA IPC coverage.
+Native MPI returned correct buffer values with a host-registration warning.
+
+The [wrapper design](../../../build-support/wrapper-common/README.md) records
+mechanisms and limits; the [CC Wrapper contract](../../../../doc/stdenv/stdenv.chapter.md#cc-wrapper)
+and [CUDA manual](../../../../doc/languages-frameworks/cuda.section.md) describe
+selection and delegation. Native primary queries report parsed driver option
+policy; they do not observe linker jobs or determine final output layout.
+Conditional compiler-policy responses/configurations, arbitrary link specs,
+late hooks and linker transformations retain the limits described in the design.
+
+## nvlink notes and dependency roles
+
+The upstream [nvlink wrapper](../packages/cuda_nvcc/README.md) replaces store
+hashes in `.note.nv.tkinfo` after linking. It operates beside NVCC's backend/SDK
+wrapper; CUDA 12 retains the upstream `nvvm/lib64` alias needed for device LTO.
+
+`cudaPackages.tests.nvlink-notes` first checks BUILD NVCC's prefix is absent from
+target `-L` arguments in a dry run, then checks recorded notes are scrubbed.
+Sanitized notes alone cannot prove selection of the correct platform's resources.
+The upstream `cudaPackages.cuda_nvcc.tests` also covers note cleanup, options
+files, process behavior and direct nvlink use. Cross tests select BUILD's compiler
+before embedding executable paths; local HOST overrides do not alter that BUILD
+sibling. GPU execution is separate.
+
+## Prior evidence and its limits
+
+The [pre-rebase record at `e58dcdca81f2`](https://github.com/ConnorBaker/nixpkgs/blob/e58dcdca81f2830a83491cb3f1c9376924d07ddf/pkgs/development/cuda-modules/review/README.md)
+retains exact-source build, installed execution and profiling results, plus
+builder-specific skip rationale. Those artifacts preceded current compiler and
+dependency-graph changes; they establish neither current production acceptance
+nor current performance. Repeat matched profiling before making performance claims.
+
+The bounded GNU header/runtime controls explain the header policy: GNU 15
+headers with GNU 14's runtime failed localized C++20 chrono (`GLIBCXX_3.4.34`),
+while matching GNU 14 providers passed. CUDA 12.9 rejected GNU 16's
+`__builtin_ctzg`, while GNU 14 headers with GNU 16's runtime passed native/Spark
+CCCL and C++20 checks. Both frontend and runtime constraints matter; release
+ordering does not prove compatibility of arbitrary forks.
+
+## Installed tests
+
+`magma.tests.pkg-config-flags` checks public macro exports during configuration,
+including conditional definitions, without compiling MAGMA's implementation.
+
+Triton's `tests.runtime-compilers` compiles and loads C and C++ libraries with
+an empty `PATH`, without a GPU. It checks the installed compiler defaults;
+explicit `CC` and `CXX` still select caller compilers.
+
+Build `-A torch.tests.tester-cppExtension`, then run
+`bin/tester-torch-cpp-extension` on HOST outside stdenv.
+`TORCH_CUDA_ARCH_LIST=12.1a` selects Spark. Run Torch's
+[cpu-dot.py](../../python-modules/torch/tests/cpu-dot.py) and
+[csr-reductions.py](../../python-modules/torch/tests/csr-reductions.py) in the
+installed Python environment. See [MAGMA's instructions](../../../by-name/ma/magma/tests/README.md)
+for `runtime.py --suite dense|sparse` and [PyCUDA's instructions](../../python-modules/pycuda/README.md)
+for managed-memory GPU checks.
+
+External driver adapters should expose matching OS NVIDIA libraries, including
+NVML where required, rather than an entire foreign distribution's library
+directory. Use installed tools and a supported locale; numerical success does
+not prove driver registration or transport behavior.
diff --git a/pkgs/development/cuda-modules/review/fp8-rowwise-runtime.py b/pkgs/development/cuda-modules/review/fp8-rowwise-runtime.py
new file mode 100644
index 000000000000..ffe4831aaf09
--- /dev/null
+++ b/pkgs/development/cuda-modules/review/fp8-rowwise-runtime.py
@@ -0,0 +1,146 @@
+#!/usr/bin/env python3
+"""Separate supported-GB10 FP8 rowwise check; --profile observes dispatch separately."""
+import argparse
+import json
+import os
+from pathlib import Path
+import time
+
+import torch
+from torch.nn.functional import ScalingType, scaled_mm
+
+
+
+def prepare(shape, exact):
+    m, k, n = shape
+    generator = torch.Generator().manual_seed(545092 + m + k + n)
+    if exact:
+        a_cpu = torch.full((m, k), 0.5)
+        b_storage_cpu = torch.full((n, k), 0.5)
+        scale_a_cpu = (2.0 ** (torch.arange(m) % 3 - 1)).reshape(m, 1)
+        scale_b_cpu = (2.0 ** (torch.arange(n) % 3 - 1)).reshape(1, n)
+        bias_cpu = None
+    else:
+        # Bounded inputs avoid overflow/saturation, while quantization is real.
+        a_cpu = torch.rand((m, k), generator=generator) * 2 - 1
+        b_storage_cpu = torch.rand((n, k), generator=generator) * 2 - 1
+        scale_a_cpu = (0.5 + (torch.arange(m) % 8) / 16).reshape(m, 1)
+        scale_b_cpu = (0.5 + (torch.arange(n) % 8) / 16).reshape(1, n)
+        bias_cpu = torch.linspace(-0.25, 0.25, n).to(torch.bfloat16)
+    a_fp8_cpu = a_cpu.to(torch.float8_e4m3fn)
+    b_storage_fp8_cpu = b_storage_cpu.to(torch.float8_e4m3fn)
+    a_dequant = a_fp8_cpu.float().double() * scale_a_cpu.double()
+    b_dequant = b_storage_fp8_cpu.float().double().t() * scale_b_cpu.double()
+    reference = a_dequant @ b_dequant
+    if bias_cpu is not None:
+        reference += bias_cpu.double()
+    reference = reference.to(torch.bfloat16)
+    if exact:
+        analytic = (k * 0.25 * scale_a_cpu * scale_b_cpu).to(torch.bfloat16)
+        torch.testing.assert_close(reference, analytic, atol=0, rtol=0)
+    prepared = {
+        "a": a_fp8_cpu.cuda(),
+        # Form the transpose after upload so B is definitely column-major.
+        "b": b_storage_fp8_cpu.cuda().t(),
+        "scale_a": scale_a_cpu.cuda(),
+        "scale_b": scale_b_cpu.cuda(),
+        "bias": None if bias_cpu is None else bias_cpu.cuda(),
+        "reference": reference,
+    }
+    assert prepared["a"].stride() == (k, 1)
+    assert prepared["b"].stride() == (1, k)
+    assert prepared["scale_a"].shape == (m, 1)
+    assert prepared["scale_b"].shape == (1, n)
+    assert k % 16 == n % 16 == 0
+    return prepared
+
+
+def invoke(api, data):
+    if api == "legacy":
+        return torch._scaled_mm(
+            data["a"], data["b"], data["scale_a"], data["scale_b"],
+            bias=data["bias"], out_dtype=torch.bfloat16, use_fast_accum=False,
+        )
+    return scaled_mm(
+        data["a"], data["b"], data["scale_a"], ScalingType.RowWise,
+        data["scale_b"], ScalingType.RowWise,
+        bias=data["bias"], output_dtype=torch.bfloat16, use_fast_accum=False,
+    )
+
+
+def numerical(properties):
+    rows = []
+    # First two choose TileShape.M=64; the third chooses M=128 on 48-SM GB10.
+    cases = [((64, 128, 128), True), ((128, 512, 256), False), ((1024, 128, 512), False)]
+    observed_tiles = set()
+    for shape, exact in cases:
+        m, k, n = shape
+        tile_m = 64 if ((m + 63) // 64) * ((n + 127) // 128) <= properties.multi_processor_count else 128
+        observed_tiles.add(tile_m)
+        data = prepare(shape, exact)
+        for api in ("legacy", "functional_v2"):
+            start = time.monotonic()
+            actual = invoke(api, data)
+            torch.cuda.synchronize()
+            assert actual.dtype == torch.bfloat16 and actual.shape == (m, n)
+            actual_cpu = actual.cpu()
+            assert torch.isfinite(actual_cpu).all()
+            atol, rtol = (0.0, 0.0) if exact else (0.001, 0.01)
+            torch.testing.assert_close(actual_cpu, data["reference"], atol=atol, rtol=rtol)
+            error = (actual_cpu.float() - data["reference"].float()).abs()
+            rows.append({"api": api, "shape_mkn": shape, "tile_m_from_dispatch": tile_m,
+                         "exact_control": exact, "bias": data["bias"] is not None,
+                         "atol": atol, "rtol": rtol, "max_absolute_error": error.max().item(),
+                         "rms_error": error.square().mean().sqrt().item(),
+                         "seconds": time.monotonic() - start, "status": "passed"})
+    assert observed_tiles == {64, 128}, observed_tiles
+    return {"mode": "numerical", "cases": rows, "status": "passed"}
+
+
+def observe_dispatch():
+    data = prepare((128, 512, 256), exact=False)
+    invoke("functional_v2", data)
+    torch.cuda.synchronize()
+    with torch.profiler.profile(activities=[torch.profiler.ProfilerActivity.CPU,
+                                           torch.profiler.ProfilerActivity.CUDA]) as trace:
+        actual = invoke("functional_v2", data)
+        torch.cuda.synchronize()
+    torch.testing.assert_close(actual.cpu(), data["reference"], atol=0.001, rtol=0.01)
+    names = sorted({event.name for event in trace.events() if "CUDA" in str(event.device_type)})
+    selected = [name for name in names if "sm120" in name.lower()]
+    result = {"mode": "profile", "cuda_kernel_names": names, "sm120_kernel_names": selected,
+              "status": "passed" if selected else "sm120_path_not_observed"}
+    return result
+
+
+def main():
+    parser = argparse.ArgumentParser(description=__doc__)
+    parser.add_argument("--profile", action="store_true")
+    parser.add_argument("--metadata", type=Path, required=True)
+    args = parser.parse_args()
+    metadata = json.loads(args.metadata.read_text())
+    assert Path(torch.__file__).resolve().is_relative_to(metadata["torch"]["outputs"]["out"])
+    assert not any(key.startswith("NIX_") for key in os.environ)
+    assert "CC" not in os.environ and "CXX" not in os.environ
+    assert torch.cuda.is_available()
+    assert torch.version.cuda == metadata["cuda"]
+    assert torch.cuda.get_device_capability() == (12, 1)
+    assert "sm_121a" in torch.cuda.get_arch_list()
+    assert torch._C._get_sm_carveout_experimental() is None
+    torch.set_num_threads(2)
+    properties = torch.cuda.get_device_properties(0)
+    result = observe_dispatch() if args.profile else numerical(properties)
+    result.update({"torch": torch.__version__, "torch_file": str(Path(torch.__file__).resolve()),
+                   "torch_drv": metadata["torch"]["drv"], "cuda": torch.version.cuda,
+                   "device": properties.name, "capability": torch.cuda.get_device_capability(),
+                   "num_sms": properties.multi_processor_count,
+                   "input_dtype": "float8_e4m3fn", "output_dtype": "bfloat16",
+                   "scaling": "nonuniform FP32 [M,1] and [1,N] decoding scales",
+                   "reference": "CPU FP64 matmul after FP8 dequantization, then BF16 rounding",
+                   "use_fast_accum": False})
+    print(json.dumps(result, indent=2), flush=True)
+    return 0 if result["status"] == "passed" else 2
+
+
+if __name__ == "__main__":
+    raise SystemExit(main())
diff --git a/pkgs/development/cuda-modules/review/mpi-runtime.py b/pkgs/development/cuda-modules/review/mpi-runtime.py
new file mode 100644
index 000000000000..ba1f44f7f74e
--- /dev/null
+++ b/pkgs/development/cuda-modules/review/mpi-runtime.py
@@ -0,0 +1,182 @@
+"""Check installed HOST MPI wrappers and local collectives without a setup hook.
+
+Run on the HOST with rebuild.nix's metadata JSON. Requires a GPU for the
+single-PE NVSHMEM example; this is not a multi-node or RDMA test.
+"""
+
+import argparse
+import json
+import os
+from pathlib import Path
+import shlex
+import subprocess
+import tempfile
+
+
+parser = argparse.ArgumentParser(description=__doc__)
+parser.add_argument("--metadata", type=Path, required=True)
+parser.add_argument("--driver-library-path", required=True)
+parser.add_argument("--cuda-include", type=Path, required=True)
+parser.add_argument("--skip-nvshmem", action="store_true")
+args = parser.parse_args()
+metadata = json.loads(args.metadata.read_text())
+
+
+def executable(package, name):
+    paths = [Path(output) / "bin" / name for output in metadata[package]["outputs"].values()]
+    return str(next(path for path in paths if path.is_file()))
+
+
+with tempfile.TemporaryDirectory(prefix="mpi-runtime-") as tmp:
+    directory = Path(tmp)
+    env = {
+        "HOME": tmp,
+        "TMPDIR": tmp,
+        "PATH": "/run/current-system/sw/bin",
+        "LC_ALL": "C",
+        "LD_LIBRARY_PATH": args.driver_library_path,
+        "OMP_NUM_THREADS": "2",
+        "OPENBLAS_NUM_THREADS": "2",
+    }
+    results = []
+
+    def run(command, **kwargs):
+        result = subprocess.run(
+            command, env=env, cwd=directory, text=True, encoding="utf-8",
+            errors="backslashreplace", capture_output=True, timeout=120, **kwargs
+        )
+        record = dict(command=command, exit=result.returncode, stdout=result.stdout, stderr=result.stderr)
+        results.append(record)
+        print(json.dumps(record), flush=True)
+        result.check_returncode()
+        return result.stdout
+
+    c_source = """#include <mpi.h>
+#include <stdio.h>
+int main(void) {
+    int major, minor;
+    if (MPI_Get_version(&major, &minor) != MPI_SUCCESS || major < 3) return 1;
+    printf("MPI %d.%d\\n", major, minor);
+    return 0;
+}
+"""
+    for wrapper, extension in (("mpicc", "c"), ("mpicxx", "cpp")):
+        compiler = shlex.split(run([executable("mpi", wrapper), "--showme:command"]))
+        assert compiler and os.path.isabs(compiler[0]), compiler
+        run([*compiler, "-dumpmachine"])
+        source = directory / ("version." + extension)
+        source.write_text(c_source)
+        output = directory / wrapper
+        run([executable("mpi", wrapper), str(source), "-o", str(output)])
+        run([str(output)])
+
+    compiler = shlex.split(run([executable("mpi", "mpifort"), "--showme:command"]))
+    assert compiler and os.path.isabs(compiler[0]), compiler
+    run([*compiler, "-dumpmachine"])
+    source = directory / "collective.f90"
+    source.write_text("""program collective
+  use mpi_f08
+  use, intrinsic :: ieee_arithmetic, only: ieee_is_finite
+  implicit none
+  integer :: ierr, rank, count, sent, received, bytes
+  logical :: logical_sent, logical_received
+  real(kind=16) :: real_sent, real_received, expected
+  call MPI_Init(ierr)
+  if (ierr /= MPI_SUCCESS) stop 1
+  call MPI_Comm_rank(MPI_COMM_WORLD, rank, ierr)
+  if (ierr /= MPI_SUCCESS) stop 2
+  call MPI_Comm_size(MPI_COMM_WORLD, count, ierr)
+  if (ierr /= MPI_SUCCESS) stop 3
+  sent = rank + 1
+  call MPI_Allreduce(sent, received, 1, MPI_INTEGER, MPI_SUM, MPI_COMM_WORLD, ierr)
+  if (ierr /= MPI_SUCCESS .or. received /= count * (count + 1) / 2) stop 4
+  call MPI_Type_size(MPI_LOGICAL, bytes, ierr)
+  if (ierr /= MPI_SUCCESS .or. bytes /= storage_size(logical_sent) / 8) stop 5
+  logical_sent = rank == 0
+  call MPI_Allreduce(logical_sent, logical_received, 1, MPI_LOGICAL, MPI_LOR, MPI_COMM_WORLD, ierr)
+  if (ierr /= MPI_SUCCESS .or. .not. logical_received) stop 6
+  call MPI_Type_size(MPI_REAL16, bytes, ierr)
+  if (ierr /= MPI_SUCCESS .or. bytes /= storage_size(real_sent) / 8) stop 7
+  real_sent = real(rank + 1, kind=16) / 11.0_16
+  call MPI_Allreduce(real_sent, real_received, 1, MPI_REAL16, MPI_SUM, MPI_COMM_WORLD, ierr)
+  expected = real(count * (count + 1) / 2, kind=16) / 11.0_16
+  if (ierr /= MPI_SUCCESS .or. .not. ieee_is_finite(real_received)) stop 8
+  if (abs(real_received - expected) > 1.0e-30_16) stop 8
+  call MPI_Finalize(ierr)
+  if (ierr /= MPI_SUCCESS) stop 9
+  print *, 'MPI_F08 integer/logical/REAL16 collectives passed', rank, count
+end program
+""")
+    output = directory / "collective"
+    run([executable("mpi", "mpifort"), str(source), "-o", str(output)])
+    run([str(output)])
+    run([executable("mpi", "mpirun"), "--oversubscribe", "-n", "2",
+         "--mca", "pml", "ob1", "--mca", "btl", "self,sm", str(output)])
+
+    # CUDA headers are needed only by this consumer; MPI's installed plugin
+    # must supply its own runtime link to the real driver, without stub RPATHs.
+    source = directory / "device-buffers.c"
+    source.write_text("""#include <mpi.h>
+#include <mpi-ext.h>
+#include <cuda.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#define CUDA(call) do { CUresult e = (call); if (e != CUDA_SUCCESS) { \
+    fprintf(stderr, "%s: CUDA error %d\\n", #call, (int)e); exit(2); } } while (0)
+#define MPI(call) do { if ((call) != MPI_SUCCESS) MPI_Abort(MPI_COMM_WORLD, 3); } while (0)
+int main(int argc, char **argv) {
+    CUDA(cuInit(0));
+    CUdevice device;
+    CUcontext context;
+    CUDA(cuDeviceGet(&device, 0));
+    CUDA(cuDevicePrimaryCtxRetain(&context, device));
+    CUDA(cuCtxSetCurrent(context));
+    MPI(MPI_Init(&argc, &argv));
+    if (!MPIX_Query_cuda_support()) MPI_Abort(MPI_COMM_WORLD, 4);
+    int rank, count;
+    MPI(MPI_Comm_rank(MPI_COMM_WORLD, &rank));
+    MPI(MPI_Comm_size(MPI_COMM_WORLD, &count));
+    CUdeviceptr sent, received;
+    int host_sent[32], host_received[32];
+    for (int i = 0; i < 32; ++i) host_sent[i] = rank * 100 + i;
+    CUDA(cuMemAlloc(&sent, sizeof(host_sent)));
+    CUDA(cuMemAlloc(&received, sizeof(host_received)));
+    CUDA(cuMemcpyHtoD(sent, host_sent, sizeof(host_sent)));
+    MPI(MPI_Sendrecv((void *)(uintptr_t)sent, 32, MPI_INT, (rank + 1) % count, 7,
+                    (void *)(uintptr_t)received, 32, MPI_INT, (rank + count - 1) % count, 7,
+                    MPI_COMM_WORLD, MPI_STATUS_IGNORE));
+    CUDA(cuMemcpyDtoH(host_received, received, sizeof(host_received)));
+    for (int i = 0; i < 32; ++i)
+        if (host_received[i] != ((rank + count - 1) % count) * 100 + i)
+            MPI_Abort(MPI_COMM_WORLD, 5);
+    CUDA(cuMemFree(sent));
+    CUDA(cuMemFree(received));
+    printf("CUDA-aware MPI device-buffer exchange passed: rank %d of %d\\n", rank, count);
+    MPI(MPI_Finalize());
+    CUDA(cuDevicePrimaryCtxRelease(device));
+    return 0;
+}
+""")
+    output = directory / "device-buffers"
+    run([executable("mpi", "mpicc"), str(source), "-I" + str(args.cuda_include),
+         str(Path(args.driver_library_path) / "libcuda.so.1"), "-o", str(output)])
+    env["OMPI_MCA_accelerator"] = "cuda"
+    run([str(output)])
+    run([executable("mpi", "mpirun"), "--oversubscribe", "-n", "2",
+         "--mca", "pml", "ob1", "--mca", "btl", "self,smcuda", str(output)])
+    # Exercise the existing tmpfs-backed mmap option too. CUDA host registration
+    # can reject file-backed mappings on filesystems such as ZFS. Neither run
+    # disables CUDA IPC; these 128-byte messages do not prove an IPC data path.
+    run([executable("mpi", "mpirun"), "--oversubscribe", "-n", "2",
+         "--mca", "pml", "ob1", "--mca", "btl", "self,smcuda",
+         "--mca", "shmem_mmap_relocate_backing_file", "1", str(output)])
+    if not args.skip_nvshmem:
+        env.update(NVSHMEM_REMOTE_TRANSPORT="none", NVSHMEM_BOOTSTRAP="MPI")
+        output = run([executable("nvshmem", "examples/dev-guide-ring-mpi")])
+        assert [line for line in output.splitlines() if "received message" in line] == [
+            "0: received message 0"
+        ], output
+    print(json.dumps(dict(passed=True, mpi=metadata["mpi"],
+                          nvshmem=None if args.skip_nvshmem else metadata["nvshmem"],
+                          checks=len(results))))
diff --git a/pkgs/development/cuda-modules/review/rebuild.nix b/pkgs/development/cuda-modules/review/rebuild.nix
new file mode 100644
index 000000000000..fc93ac4252c7
--- /dev/null
+++ b/pkgs/development/cuda-modules/review/rebuild.nix
@@ -0,0 +1,197 @@
+# Full native/cross targets using ordinary production package selection.
+{
+  source ? ../../../..,
+  cross ? true,
+  release ? "13_4",
+  enableCudaDriverCompat ? false,
+  cudaCapabilities ? if cross then [ "12.1a" ] else [ "8.9" ],
+}:
+let
+  pkgs = import source {
+    localSystem = "x86_64-linux";
+    crossSystem = if cross then "aarch64-linux" else null;
+    config = {
+      allowUnfree = true;
+      cudaSupport = true;
+      inherit cudaCapabilities enableCudaDriverCompat;
+      cudaForwardCompat = false;
+    };
+  };
+  lib = import (source + /lib);
+  selectRelease =
+    release:
+    let
+      cuda = pkgs."cudaPackages_${release}";
+      inherit (cuda.pkgs) mpi;
+      nvshmem = cuda.libnvshmem;
+      torch = cuda.pkgs.python3Packages.torch;
+      magma = lib.findFirst (
+        input: lib.getName input == "magma"
+      ) (throw "Torch no longer exposes its MAGMA build input") torch.buildInputs;
+      runtime = torch.pythonModule.withPackages (ps: [
+        torch
+        ps.numpy
+      ]);
+      describe = package: {
+        drv = package.drvPath;
+        outputs = lib.genAttrs package.outputs (name: package.${name}.outPath);
+      };
+      runtimeCC = cuda.pkgs.pkgsHostHost.targetPackages.stdenv.cc;
+      runtimeTool = package: {
+        drv = package.drvPath;
+        out = (lib.getBin package).outPath;
+      };
+    in
+    {
+      inherit
+        torch
+        magma
+        runtime
+        cuda
+        mpi
+        nvshmem
+        ;
+      saxpy = cuda.saxpy;
+      # Torch's unpack and patch phases alone: every patch and postPatch must
+      # apply, without building Torch.
+      torchPatches = torch.overrideAttrs (old: {
+        pname = "${old.pname}-patches";
+        # postPatch reads only cuda_cudart's pkg-config file.
+        nativeBuildInputs = lib.filter (
+          input: lib.getName input == "pkg-config-wrapper"
+        ) old.nativeBuildInputs;
+        buildInputs = [ cuda.cuda_cudart ];
+        propagatedBuildInputs = [ ];
+        propagatedNativeBuildInputs = [ ];
+        phases = [
+          "unpackPhase"
+          "patchPhase"
+          "markPhase"
+        ];
+        markPhase = ''
+          for output in $(getAllOutputNames); do
+            mkdir -p "''${!output}"
+            echo "${old.pname} ${old.version} patched" > "''${!output}/patched"
+          done
+        '';
+      });
+      runtimeTools = {
+        torch = describe torch;
+        runtime = describe runtime;
+        cuda = cuda.cudaMajorMinorVersion;
+        capabilities = torch.cudaCapabilities;
+        cxx = lib.getExe' runtimeCC "${runtimeCC.targetPrefix}c++";
+        tools = lib.mapAttrs (_: runtimeTool) {
+          bash = cuda.pkgs.bash;
+          ninja = cuda.pkgs.ninja;
+          cc = runtimeCC;
+          nvcc = cuda.cuda_nvcc;
+          cccl = lib.getInclude cuda.cccl;
+          cudart = lib.getLib cuda.cuda_cudart;
+          cudartInclude = lib.getInclude cuda.cuda_cudart;
+        };
+      };
+      metadata = {
+        mpi = describe mpi;
+        nvshmem = describe nvshmem;
+        torch = describe torch;
+        magma = describe magma;
+        runtime = describe runtime;
+        saxpy = describe cuda.saxpy;
+        magmaPkgConfig = describe magma.tests.pkg-config;
+        magmaPkgConfigClang = describe magma.tests.pkg-config-clang;
+        cuda = torch.cudaPackages.cudaMajorMinorVersion;
+        capabilities = torch.cudaCapabilities;
+        torchCmakeFlags = torch.cmakeFlags;
+        magmaCmakeFlags = magma.cmakeFlags;
+        nativeTools = map (input: input.name or (toString input)) torch.nativeBuildInputs;
+      };
+      interfaces =
+        let
+          frontend =
+            withJson:
+            cuda.tests.cudnn-frontend.cmake.override {
+              cudnn-frontend = cuda.cudnn-frontend.override {
+                withSamples = false;
+                withTests = false;
+                inherit withJson;
+              };
+              inherit withJson;
+            };
+        in
+        lib.genAttrs [
+          "cuda_cupti"
+          "cudnn"
+          "libcublasmp"
+          "libcusolvermp"
+          "libcusparse_lt"
+          "libcutensor"
+          "cuquantum"
+        ] (name: cuda.${name}.tests.headers)
+        // {
+          cutlass = cuda.cutlass.tests.cmake;
+          cudnn-frontend = frontend true;
+          cudnn-frontend-without-json = frontend false;
+          nvshmem = cuda.libnvshmem.tests.cmake;
+        }
+        // lib.optionalAttrs (lib.meta.availableOn pkgs.stdenv.hostPlatform cuda.libcudss) {
+          cudss = cuda.libcudss.tests.cmake;
+        }
+        // lib.concatMapAttrs (
+          name: package:
+          lib.optionalAttrs (lib.meta.availableOn pkgs.stdenv.hostPlatform package) (
+            lib.mapAttrs' (test: value: lib.nameValuePair "${name}-${test}" value) package.tests
+          )
+        ) (lib.filterAttrs (name: _: lib.hasPrefix "nvpl_" name) cuda);
+      regressions =
+        lib.concatMapAttrs
+          (
+            name: test:
+            {
+              ${name} = test;
+            }
+            // lib.mapAttrs' (childName: child: lib.nameValuePair "${name}-${childName}" child) (
+              test.tests or { }
+            )
+          )
+          (
+            lib.genAttrs [
+              "nvcc-discovery"
+              "cudart-pkg-config"
+              "pkg-config"
+              "cudatoolkit"
+              "backend-headers"
+              "backend-stdenv"
+              "scope"
+              "nvcc-backend"
+              "nvcc-cmake"
+              "nvcc-data-outputs"
+              "nvcc-fortify"
+              "nvcc-hook"
+              "nvcc-outputs"
+              "nvcc-roles"
+              "nvcc-runtime"
+              "nvlink-notes"
+              "redist-outputs"
+              "redist-runtime"
+              "redist-variants"
+            ] (name: cuda.tests.${name})
+          )
+        // {
+          cudart-no-compiler = cuda.cuda_cudart.tests.no-compiler;
+        }
+        // lib.optionalAttrs (!cross && release == "12_9") {
+          scope-graphs = pkgs.tests.top-level.cudaPackageGraphs;
+        };
+    };
+  releases = lib.genAttrs [ "12_9" "13_4" ] selectRelease;
+in
+selectRelease release
+// {
+  matrix = lib.genAttrs [ "interfaces" "regressions" ] (
+    group:
+    lib.mapAttrs' (
+      release: value: lib.nameValuePair "cudaPackages_${release}" (lib.recurseIntoAttrs value.${group})
+    ) releases
+  );
+}
diff --git a/pkgs/development/python-modules/pycuda/README.md b/pkgs/development/python-modules/pycuda/README.md
new file mode 100644
index 000000000000..aed231243ec4
--- /dev/null
+++ b/pkgs/development/python-modules/pycuda/README.md
@@ -0,0 +1,52 @@
+`managed-memory-test.py` requires a real NVIDIA GPU with managed-memory support
+and a working driver. It uses the installed PyCUDA extension and its packaged
+NVCC to compile and execute a small kernel. No stdenv setup hooks or compiler
+on `PATH` are needed. The separate `passthru.tests.jit` test only compiles code
+with a driver stub and does not exercise managed allocation or GPU execution.
+
+For example, from the repository root on an SM 8.9 GPU:
+
+```sh
+pycudaEnv=$(nix build --impure --no-link --print-out-paths --expr '
+  let
+    pkgs = import ./. {
+      config = {
+        allowUnfree = true;
+        cudaSupport = true;
+        cudaCapabilities = [ "8.9" ];
+      };
+    };
+  in pkgs.python3.withPackages (ps: [ ps.pycuda ])
+')
+env -i HOME="$HOME" TMPDIR="${TMPDIR:-/tmp}" PATH="$PATH" \
+  LD_LIBRARY_PATH=/run/opengl-driver/lib \
+  OMP_NUM_THREADS=2 OPENBLAS_NUM_THREADS=2 \
+  "$pycudaEnv/bin/python" \
+  pkgs/development/python-modules/pycuda/managed-memory-test.py --arch sm_89
+```
+
+Choose one capability and matching `--arch` for the GPU being tested. The driver
+directory above is the NixOS location; on another system, use the directory
+containing the real driver libraries, never the CUDA SDK stubs. To select another
+release, replace `ps.pycuda` with, for example,
+`(ps.pycuda.override { cudaPackages = pkgs.cudaPackages_12_9; })`. Cross-built
+Python environments must be run on their HOST platform.
+
+Each run checks all four managed-array APIs in C and Fortran order: defaults
+and explicit `GLOBAL` allocations receive GPU updates, explicit `HOST`
+allocations are checked on the CPU, and explicit zero flags must still fail.
+GPU work is synchronized before inspecting or releasing its arrays. A successful
+run prints JSON containing 32 checks; a missing GPU or unsupported allocation
+fails instead of silently skipping.
+
+The [CUDA review and archived acceptance evidence](../../cuda-modules/review/README.md)
+covers CUDA 12.9 and 13.3, native x86_64 and cross-built AArch64 packages: 128
+checks, including 64 GPU updates. This is a focused default-argument regression,
+not exhaustive coverage of managed-memory migration or stream association.
+
+`passthru.tests.curandBuffers` runs `curand-buffer-test.py` with the SDK driver
+stub, without a GPU context. It checks the guarded direction-vector and scramble
+table bindings: valid counts (including repetition beyond 20,000 entries),
+rejected counts and buffer sizes, writable contiguous storage, untouched trailing
+capacity, and release of Python buffer exports. Run this regression only against
+the patched package; its rejected-input cases are not baseline reproductions.
