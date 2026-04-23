From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: envoy
Date: Thu, 23 Apr 2026 02:13:14 +0000
Message-ID: <438433.c4301279641@nixpkgs.nixlore.dev>
In-Reply-To: <438433@nixpkgs.nixlore.dev>
References: <438433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438433#issuecomment-4301279641
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not believe the PR mentioned above is going to fix the hash drifting issue. I have been experiencing hash mismatches recently trying to rebuild the `deps` source. I believe the issue has to do with a lack of go version pinning in the source repository. On March 31, I had actually pinned my `depsHash` to the same version as is in the PR above prior to finding this issue. It worked for a time but I recently had to build on a new machine and it ran into a hash mismatch. This is after the latest go release 1.26.2 around April 7, 2026, and I believe I can prove that this is the issue.

Upfront disclosure: I used an LLM to help me investigate, diagnose, and fix this issue. I read everything it investigated and understand as much as I understand Bazel rules, which is not a lot. I believe that it certainty found the symptom (because that part is trivial), I have strong certainty that it understands the issue because I threaded through the code it found but I do not know a lot about Bazel, and I have strong certainty that the solution is correct because it doesn't look insane and hash patching is par for the course in this project.

I have the fix implemented and verified that it builds again for `x86_64-linux`. I will submit a PR soon to fix this issue. I do not have an `aarch64-linux` machine and could use help acquiring the correct `depsHash` for that architecture.

## Here is the problem that we all have seen

The envoy package's `depsHash` (fixed-output derivation hash for the dependency
tarball) drifts over time. Building `envoy.deps` succeeds, but `--rebuild`
fails with a hash mismatch days or weeks later, with no code changes.
```
error: hash mismatch in fixed-output derivation '.../envoy-1.36.5-deps.tar.drv':
         specified: sha256-dQpkB4jRfJOB14AO5ynoL3VObI1af7nTI3vbMr5N6/g=
            got:    sha256-EVA98FTor12oHkhX1bgRTlglaZkRUxC6prcunwG7SbU=
```
These are the two hashes I used. I believe the first is what is current.

## Finding the source difference

I unpaced the two tar files and ran `diff`.
```
$ diff -rq /tmp/envoy-good/external /tmp/envoy-bad/external 2>/dev/null
Only in bad:  repository_cache/content_addressable/sha256/1d02b5557bdb7955...
Only in good: repository_cache/content_addressable/sha256/8dfb1dd560317fa2...
```
- The ONLY difference is this single `repository_cache` entry
- Both entries are ~2 MB JSON files — the Go version listing
- All other 207 cache entries are identical

Inspecting the two cache entries confirms the mutable content:
```
$ head -5 /tmp/envoy-good/external/repository_cache/content_addressable/sha256/8dfb1dd.../file
[
 {
  "version": "go1.26.1",
  "stable": true,
  "files": [

$ head -5 /tmp/envoy-bad/external/repository_cache/content_addressable/sha256/1d02b55.../file
[
 {
  "version": "go1.26.2",
  "stable": true,
  "files": [
```
## Root causing the issue

I am going to share the LLMs findings verbatim.

`rules_go` v0.50.0's `go_download_sdk` rule fetches a mutable JSON listing of
all Go releases from `https://go.dev/dl/?mode=json&include=all` to look up the
SHA-256 hash of the pinned Go SDK archive. This download has **no `sha256`
verification parameter**, so its content is not pinned. Bazel stores it in the
`repository_cache` as a content-addressed entry. Every new Go release (e.g.
go1.26.2) changes the JSON, producing a different content hash and thus a
different `repository_cache` directory name, which changes the tarball hash.

### Source code evidence

In `io_bazel_rules_go/go/private/sdk.bzl` (rules_go v0.50.0), lines 74-93:
```python
if not sdks:
    # If sdks was unspecified, download a full list of files.
    # If version was unspecified, pick the latest version.
    # Even if version was specified, we need to download the file list
    # to find the SHA-256 sum. If we don't have it, Bazel won't cache
    # the downloaded archive.
    if not version:
        ctx.report_progress("Finding latest Go version")
    else:
        ctx.report_progress("Finding Go SHA-256 sums")
    ctx.download(
        url = [
            "https://go.dev/dl/?mode=json&include=all",
            "https://golang.google.cn/dl/?mode=json&include=all",
        ],
        output = "versions.json",
    )

    data = ctx.read("versions.json")
    ctx.delete("versions.json")
```
Key observations:

- `ctx.download()` at line 84 has **no `sha256` parameter** — the download is
  not hash-verified. This is intentional: the listing is mutable (it changes
  with every Go release), so it cannot be pinned.
- `ctx.delete("versions.json")` at line 93 removes the file from the workspace
  directory (`$bazelOut/external/go_sdk/`), but Bazel's `--repository_cache`
  separately stores every `ctx.download()` result in
  `repository_cache/content_addressable/sha256/<content-hash>/file`. The delete
  does not touch the cache.

### Call chain

Envoy's `bazel/dependency_imports.bzl` (at commit 4174994) calls:

1. `go_register_toolchains("1.24.6")` which internally calls
   `go_download_sdk(name = "go_sdk", version = "1.24.6")` — without `sdks`
   (see `sdk.bzl` lines 667-671)
2. `envoy_download_go_sdks("1.24.6")` which calls `go_download_sdk` for 4
   more platforms (linux_amd64, linux_arm64, darwin_amd64, darwin_arm64) —
   none pass `sdks`

All 5 calls trigger the version listing fetch. The first call downloads and
caches; subsequent calls use the cached copy. Only one cache entry exists
because the content is identical within a single build.

### Chain of causation

1. New Go version released (e.g. go1.26.2)
2. `go.dev/dl/?mode=json&include=all` response changes (~23 KB larger)
3. `go_download_sdk` fetches new response during `bazel build --nobuild`
4. Stored as `repository_cache/content_addressable/sha256/<new-hash>/file`
5. Old hash entry absent from new build, new hash entry present
6. `tar cf` produces different tarball content
7. Fixed-output derivation hash mismatch
