From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Mon, 07 Sep 2026 21:39:43 +0000
Message-ID: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates ZITADEL from 2.71.7 (2025-04-09) to 4.20.3 (2026-11-13), packages the standalone Login V2 frontend as a new top-level `zitadel-login`, and bumps `protoc-gen-js` to 4.0.2, which the new ZITADEL console codegen needs.

Changelogs:

- zitadel: <https://github.com/zitadel/zitadel/releases> (v3.0.0 … v4.20.3); the two most relevant upstream milestones for packaging are [v4.0.0](https://github.com/zitadel/zitadel/releases/tag/v4.0.0) ("Login V2 as default", API v2) and technical advisory [A-10015](https://zitadel.com/docs/support/advisory/a10015) (CockroachDB support dropped in favour of PostgreSQL as of v3.0.0).
- protoc-gen-js: <https://github.com/protocolbuffers/protobuf-javascript/releases/tag/v4.0.2>

Motivation, briefly: 2.71.7 is ~17 months old and sits inside the affected version ranges of a number of upstream ZITADEL security advisories (for example [GHSA-jq8w-8q2f-ffm9](https://github.com/zitadel/zitadel/security/advisories/GHSA-jq8w-8q2f-ffm9), affected `<= 2.71.19`). 4.20.3 is the current release and fixes the eight advisories published 2026-11-13 (`4.0.0 - 4.20.2` affected, for example the Login V2 authentication bypass [GHSA-3gwf-ph53-v73c](https://github.com/zitadel/zitadel/security/advisories/GHSA-3gwf-ph53-v73c)). It is also past 4.19.5, the fix for the device authorization account takeover tracked in #580843 (`4.0.0` before `4.19.5` affected), and past 4.17.3, the fix for the three advisories published 2026-09-04 (`4.0.0 - 4.17.2` affected). The rest of this description is packaging-focused; upstream's advisory pages are the authority on the security side.

## Why these three commits are one PR

ZITADEL's build system moved from a Makefile (removed upstream) to an Nx monorepo (pnpm workspaces) between 2.71.7 and 4.x, so the bump is a repackaging rather than a version string change. Two things fall out of that:

- The console's protobuf codegen now runs upstream's own `console/buf.gen.yaml`, which pins `protoc-gen-js` 4.0.2 (see upstream's `console/scripts/install-proto-plugins.sh`). Building the new console against nixpkgs' 3.21.4 is a version mismatch against the `google-protobuf` runtime the console depends on, so the `protoc-gen-js` bump has to land with the zitadel bump.
- Login V2 (`apps/login`) did not exist as a separate unit in 2.71.7 and is a separately deployed HTTP service in 4.x, so it gets its own package.

Each commit is self-contained and separately reviewable; they are ordered so that every commit builds.

## `protoc-gen-js: 3.21.4 -> 4.0.2`

4.0.0 switched the build from `WORKSPACE` to bzlmod, which needs three adjustments to the Bazel plumbing:

- Bazel resolves the module graph in the build phase too, which is sandboxed and has no network, so the package pins a checkout of the Bazel Central Registry and points `--registry` at it rather than letting Bazel reach out to `https://bcr.bazel.build`. Same approach as `livegrep`, and deliberately the same registry revision so the two share a store path.
- bzlmod namespaces the host-inspecting config repositories by the module extension that generates them, so `buildBazelPackage`'s unprefixed `local_*` globs no longer match them. Two have to be removed from the fixed-output deps tarball: `local_config_shell` (new in the 4.x dependency graph, via `rules_shell`) embeds the absolute path of the build shell and trips the fetch derivation's `allowedRequisites`, and `local_config_cc_toolchains` registers `@local_config_cc//:cc-compiler-k8`, which would pin the deps tarball to the CPU it was generated on. Bazel regenerates both offline during the build phase.
- `removeLocalConfigCC = false` was a no-op: `buildBazelPackage` spells the argument `removeLocalConfigCc`, so the misspelled one fell through to `mkDerivation` and `local_config_cc` was being removed regardless. The dead line is dropped and the cleanup above states the intent explicitly.

`meta.maintainers` was empty; adding myself.

## `zitadel: 2.71.7 -> 4.20.3`

The bump extracts the real underlying build commands out of Nx's `project.json` / `package.json` scripts rather than invoking Nx, matching the existing packaging approach.

- `package.nix`: Go binary via `buildGoModule`, unchanged in kind but updated for the new source layout. `subPackages = [ "." ]` is now required, otherwise `buildGoModule` also tries (and fails) to build doc snippets under `apps/docs` and `apps/login/acceptance`. Adds `protoc-gen-connect-go` to the codegen plugin set. Build date is injected from `SOURCE_DATE_EPOCH`.
- `console.nix`: `buf` codegen plus a pnpm/Angular production build (`ng build --configuration production --base-href=/ui/console/`), still embedded into the Go binary via `statik` exactly as before. `console-use-local-protobuf-plugins.patch` is dropped — upstream's own `console/buf.gen.yaml` now references local plugin names directly.
- `javascript.nix` (new): the `fetchPnpmDeps` store and the `packages/zitadel-proto` protobuf-es codegen the console build needs, out of the repository-wide `pnpm-lock.yaml`. The generated package is also exposed as `passthru.protoPackageGenerated`, because `zitadel-login` builds against the same one.
- `internal/api/ui/login/static/resources/generate.go`'s `//go:generate` directive changed from `sass` to `pnpm sass`; nixpkgs' `sass` package (Ruby-based) is the wrong tool for that invocation, so it is patched to call `dart-sass` directly.
- `meta.maintainers`: adds me alongside @nrabulinski.

### Protobuf codegen

Only one step of the codegen genuinely needs the network: `buf` resolves the BSR modules pinned in `proto/buf.lock`. That step, and nothing else, is the fixed-output derivation — `buf export` of each locked module as plain `.proto` files, which come out the same whichever `buf` version fetches them. Compiling the workspace into a descriptor set is an ordinary derivation, with the exported modules as local workspace modules instead of BSR ones: the bytes of a `buf` image change between `buf` releases (1.72.0 and 1.75.0 differ), so a hash recorded over it would break on every `buf` bump. The three generation steps (`protoc-gen-js` and friends for the console, the Go plugins for the API stubs, `protoc-gen-es` for `packages/zitadel-proto`) run offline against that image as ordinary derivations.

This is load-bearing rather than cosmetic, and it is why the `protoc-gen-js` bump above can do anything at all. Putting the generators themselves inside fixed-output derivations — which is what the package did before — pins their output by hash: a fixed-output derivation is content-addressed, so Nix resolves it from the recorded hash and never looks at its inputs. The console would have kept shipping 3.21.4-era output against the `google-protobuf` 4.0.2 runtime that `console/package.json` pins, and the two disagree on the reader API for packable fields. 3.x emits calls to `reader.readPackedEnum()`, which 4.0.2 renamed to `readPackableEnumInto` (`JSBinaryReadWriteMethodName` in `generator/js_generator.cc`) and whose `binary/reader.js` no longer defines the old name at all, so every console response carrying a repeated enum fails to deserialize — the application list of every project (`OIDCConfig.responseTypes`, `.grantTypes`) and the login policy views (`secondFactors`, `multiFactors`), among others. Generating against the descriptor set keeps a generator bump connected to the code it generates.

`zitadel-login` does not generate `packages/zitadel-proto` itself. It takes `zitadel.protoPackageGenerated`, so there is a single generation step for both apps.

## `zitadel: fix setup of databases created by 2.71.x`

`zitadel setup` of current 4.x releases fails at step `64_change_push_position` with `type eventstore.command2[] does not exist` on every database that never ran step 64, which includes all 2.71.x databases (zitadel/zitadel#13039; reported here by @dbalan). Since this PR moves users from 2.71.7 straight to 4.x, every existing `services.zitadel` instance would hit it. This commit applies the proposed upstream fix, zitadel/zitadel#13040, as a `fetchpatch`: step 64 creates the type itself, with the same idempotent block that step 70 already uses. It is a separate commit so that it can be dropped on its own once upstream merges a fix.

## `zitadel-login: init at 4.20.3`

Login V2 (`apps/login`) gets its own top-level package rather than riding along on `zitadel`, because that is what it is upstream too: its own release tarball (`zitadel-login.tar.gz`), its own container image, its own Dockerfile, and at runtime a standalone HTTP server on its own port that talks to the API server over `ZITADEL_API_URL` with a service-user PAT.

A NixOS module deploying it as its own unit needs a first-class `pkgs.zitadel-login` to point at, and an operator who turns Login V2 off (`ZITADEL_DEFAULTINSTANCE_FEATURES_LOGINV2_REQUIRED=false`, falling back to the Login V1 UI embedded in the Go binary) should not have to build a Next.js app to get the API server. Neither build pulls in the other, checked with `nix-store -q --requisites`: `zitadel`'s build graph contains nothing of the login app, and `zitadel-login`'s contains neither the Go binary nor the console, nor their code generation.

Built in Next.js standalone output mode, with a small wrapper binary matching upstream's Docker entrypoint shape (`node apps/login/server.js` from the bundle root). `next/font/google` fetches `fonts.googleapis.com` at build time and Next 16/Turbopack errors out instead of degrading gracefully, so `login-use-local-lato-font.patch` switches it to `next/font/local` against nixpkgs' `lato`.

What `zitadel-login` shares with `zitadel` it takes from the `zitadel` package rather than building it a second time: the source pin (`inherit (zitadel) src version;`), which keeps the two version-matched and a bump in one place, and the generated `packages/zitadel-proto` (`zitadel.protoPackageGenerated`), which both apps consume unchanged. Building that package brings in the descriptor set it is generated from and the pnpm store it is generated with. The login app's own pnpm store is the one thing kept separate, because it needs different workspace packages out of the repository-wide `pnpm-lock.yaml` than the console does.

## Verification

Beyond compiling:

- `protoc-gen-js` 4.0.2: built natively on x86_64-linux and aarch64-linux; the deps tarball reproduces the same hash on both. `protoc-gen-js --version` reports 4.0.2 (the flag is new in 4.0.1), and the plugin generates JS for a proto3 file exercising enums, bytes, repeated fields, nested messages and maps. The generated code round-trips through `serializeBinary`/`deserializeBinary` against the matching `google-protobuf` 4.0.2 runtime, including the UTF-8 validation that 4.0.0 made the default.
- `zitadel` 4.20.3: started on x86_64-linux against a throwaway PostgreSQL 16 via `start-from-init`. `/debug/healthz` -> ok. `/ui/console/` served the real embedded Angular console, with its hashed main chunk (696 kB) and `assets/environment.json` both 200, so the `statik` embedding of the Angular build works. The `statik`-embedded Login V1 templates still render (`/ui/login/login/externalidp/callback` -> 200) together with their dart-sass-generated `zitadel.css` (200, 78 kB), which is what the `generate.go` patch produces. Note that plain `/ui/login/login` 302s to the console in 4.x: Login V2 is the default flow now, so the V1 entry point is not reachable without an auth request.
- The console's protobuf code, checked against the runtime it ships with rather than only compiled: the generated code contains no calls to the `readPacked*` reader methods that `google-protobuf` 4.0.2 dropped, only to the `readPackable*Into` it defines. Loading the generated code against that runtime in node and decoding real gRPC-Web responses from the running 4.20.3 above works for `ListApps` on a project with two OIDC apps whose packed repeated enums `OIDCConfig.responseTypes` and `.grantTypes` carry one and two values, and for `GetLoginPolicy` with `secondFactors` and `multiFactors` populated. Generating from the descriptor set rather than from the proto tree leaves the output alone: the Go stubs and the protobuf-es package come out byte-identical to what the previous fixed-output hashes pinned, and the console tree byte-identical to a correctly regenerated one. The fetched dependencies are byte-identical with `buf` 1.72.0 and 1.75.0, and both packages build against either; the generated code itself differs slightly between the two, because `buf` ships its own copies of the well-known types, which is why it is not pinned by a hash.
- `zitadel-login` 4.20.3: started on x86_64-linux as a standalone Next.js server against that running `zitadel` 4.20.3 (first-instance service-user PAT via `ZITADEL_SERVICE_USER_TOKEN`). `/ui/v2/login/loginname` -> 200, 39 kB, rendering the real page (`<title>Welcome back!</title>`, its `next/static` chunks, and the locally patched Lato font).
- Upgrade from 2.71.7, with the patch: a database created by `zitadel` 2.71.7 (`start-from-init`, plus one project) on PostgreSQL 16. `setup` of unpatched 4.20.3 fails at step 64 exactly as in zitadel/zitadel#13039. `setup` of this package completes on a copy of the same database; `start` then serves the project created on 2.71.7, a new project can be created, and running `setup` a second time completes. A fresh database (`start-from-init`) and a database that unpatched 4.20.3 had already set up (step 64 already done) also complete `setup` with the patch.
- aarch64-linux: `zitadel` and `zitadel-login` were **built** on aarch64-linux (cross-checked via a remote aarch64 builder), but not runtime-tested there. The HTTP smoke tests above are x86_64-linux only.
- Darwin: **not** built or tested. `meta.platforms` for all three packages includes darwin, unchanged from before this PR.
- `nixpkgs-vet` passes for the `by-name` structure.

### `nixpkgs-review` result

Run locally against the merge base of this branch (`nixpkgs-review rev HEAD -b <merge-base>`), which is upstream master as of d13c4bddb9801c86b25016cff54949f143d75054. The merge is clean and the rebuild-detection pass found five affected attributes on x86_64-linux — one added (`zitadel-login`) and four updated: the two other changed packages plus `anytype-heart` and `anytype`, which are the only reverse dependencies of `protoc-gen-js` in the tree. (`actual-server` mentions `protoc-gen-js` too, but only the npm package of that name in a `jq` patch to `package.json`; it does not use this derivation.)

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

One caveat, stated rather than glossed: the run was executed on this branch's pre-rebase tip, not on its current head. The rebase folded the protobuf codegen change into the two bump commits it belongs to, rewriting the commits without touching the tree, so the run built exactly the derivations the current head evaluates to — `8pxvmvfgp4cqmkmmkkcn4jfhjvjjc35c-zitadel-4.17.3.drv`, `2kdybvyhja2801aqnj53kg7jprfa8w6l-zitadel-login-4.17.3.drv` and `hy0n42cffpmcbx1zdzlxbp12rxblpdw6-protoc-gen-js-4.0.2.drv`, each reproducible here with `nix-instantiate -A <attr>`. Re-running it on the rebased commit exhausted memory during the second evaluation pass, so this is the report that completed.

This run also predates the bump from 4.17.3 to 4.20.3 and the setup patch, which has not been through `nixpkgs-review` again. That bump changes only `zitadel` and `zitadel-login`; `protoc-gen-js` still evaluates to the same `hy0n42cffpmcbx1zdzlxbp12rxblpdw6-protoc-gen-js-4.0.2.drv`, so the `protoc-gen-js` and `anytype` results below are unaffected. `zitadel` and `zitadel-login` 4.20.3 were built on x86_64-linux and aarch64-linux and smoke-tested on x86_64-linux as described under Verification.

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- anytype
- anytype-heart
- protoc-gen-js
- zitadel
- zitadel-login

`anytype-heart` is the one real consumer of `protoc-gen-js` in nixpkgs and it builds unchanged against 4.0.2; `anytype` rebuilds only because it depends on `anytype-heart`.

## Out of scope / known follow-ups

Calling these out explicitly rather than quietly leaving them:

- `nixos/modules/services/web-apps/zitadel.nix` has **not** been reviewed for 2.x -> 4.x compatibility beyond its `settings` example, which now shows `Database.postgres` instead of `Database.cockroach` (CockroachDB has not been supported since v3.0.0). Its `settings`/`steps` are freeform `settingsFormat` passthrough so the module still evaluates, and the CLI surface it uses (`start-from-init --config --steps --masterkeyFile --tlsMode`) is unchanged in 4.x.
- No NixOS module for `zitadel-login`. Login V2 being the default flow means a real 4.x deployment wants one, but that is module-level work, not packaging.
- The upgrade from 2.71.7 has been tested on a throwaway 2.71.7 database with test data (see Verification), **not** on a long-running real-world instance. The release note points to upstream's upgrade documentation and quotes it, and mentions the setup patch; it does not claim more. Nixpkgs does not package a 3.x release in between.
- No NixOS test and no `passthru.tests`. There is no existing `nixos/tests/zitadel*`, and the runtime verification above was done by hand against a throwaway PostgreSQL rather than being encoded as a test. Adding a NixOS test for the module seems like sensible follow-up work, but it depends on the module review above.

## Relation to existing PRs and issues

**zitadel**

- Supersedes #448518 (`zitadel: 2.71.7 -> 4.3.0`, @mlaradji, building on @sandydoo's work in #431585). That PR is still open but marked `2.status: stale` / `2.status: needs-changes`, was last touched in April, and its nixpkgs-review run reported `zitadel` failing to build on all four platforms. This PR targets 4.20.3 instead of 4.3.0 and takes a different approach to the console build, but it is very much standing on the shoulders of that work and of the investigation in #431585 — thank you both. Happy for this to be closed instead if @mlaradji would rather finish theirs.
- Would close #431585 (`Update Request: zitadel 2.71.7 -> 4.0.0`).
- Does not touch #389737 (`pkgs/zitadel: buf resiliency & update script`) or #496320 (`Zitadel: add start subcommand option`); both predate this repackaging and will need rebasing regardless of what happens here.

**protoc-gen-js**

Two open draft PRs already target this package, so to be explicit about who is doing what:

- #501832 (`protoc-gen-js: 3.21.4 -> 4.0.2`, @Prince213, draft) targets exactly the same version. It takes a different route: it drops the `gcc14Stdenv` workaround (nixpkgs#475586), drops `removeRulesCC = false`, replaces the clang `--cxxopt=-x c++` flags with `--features=-module_maps` / `--host_features=-module_maps` / `--macos_minimum_os=10.12`, and removes the `fetchAttrs.preInstall` cleanup entirely rather than extending it for bzlmod's namespaced repository names. Its own description says it "builds on darwin, but doesn't yet work on linux", which is consistent with that last point — without dropping `local_config_shell` and `local_config_cc_toolchains` from the deps tarball, the fetch derivation picks up an absolute build-shell path and a host-CPU-specific toolchain registration. Conversely, **this PR is the mirror image**: it builds and is functionally tested on x86_64-linux and aarch64-linux and is untested on darwin, and @Prince213's darwin flags look like the missing half. I would be glad to fold them in here, or to have my bzlmod deps-tarball handling folded into #501832 — whichever the maintainers prefer. Not claiming to supersede it.
- #413144 (`protoc-gen-js: 3.21.2 -> 4.0.0`, @Adda0, draft) is the earlier attempt at the same jump, currently labelled `2.status: merge conflict` and `2.status: stale`; its last nixpkgs-review run (2025-09-04) reported `protoc-gen-js`, `anytype-heart` and `anytype` all failing on x86_64-linux. This PR should make it redundant, but I would rather @Adda0 close it than assume.
- Does **not** claim to fix #453637 (`protoc-gen-js: FAILED: Build did NOT complete successfully`, aarch64-darwin) — the one #501832 references. That is a darwin C compile failure in vendored zlib and I have no darwin machine to check whether 4.0.2 changes it.

## Disclosure of AI tool use

Per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy), disclosed here separately from the commit trailers:

This work was done using Claude Code (Anthropic), with Claude Opus 5 as the primary model for implementation and Claude Sonnet 5 for orchestration, across several sessions of implementation and verification. That includes the packaging expressions, the commit messages, and this pull request description. I reviewed all of it before submission and I am accountable for it: the builds, the runtime smoke tests, and the `nixpkgs-review` run reported above were actually executed and their results are what is written here, not model output. I am happy to answer questions about any part of it directly.

The follow-up after review (license fixes, the bump to 4.20.1, the `buf`-version-independent dependency fetch, the module example, the release note, re-running the smoke tests on 4.20.1, and the updates to this description) was done with Claude Code (Claude Opus 5.5), and I reviewed it the same way. The same goes for the second round: the upstream issue and fix for the setup failure, the patch commit, the bumps to 4.20.2 and 4.20.3, and re-running the smoke tests and the 2.71.7 upgrade test on each of them.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561044
base-commit: 4e49d69b156537f005f4bfbb48360031b3a66702
