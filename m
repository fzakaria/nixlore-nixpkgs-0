From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shuck: init at 0.2.3
Date: Mon, 21 Sep 2026 20:34:50 +0000
Message-ID: <564243.r5271584965@nixpkgs.nixlore.dev>
In-Reply-To: <564243@nixpkgs.nixlore.dev>
References: <564243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564243#pullrequestreview-5271584965
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564243`
Commit: `42269e20182cc90341ceb41dd05ea4002e05058c`

---
### `aarch64-darwin`

  ✅ 1 package built:

- shuck

---

Re-reviewed at 42269e2. Thanks for making the change.

I checked the darwin gate, since restricting the skip to darwin asserts the test passes on Linux and my original report only covered aarch64-darwin. It holds up. Built on x86_64-linux against a sandboxed builder (`sandbox = true`) and the test runs and passes there:
```
test check_watch_reruns_when_files_change ... ok
```
507 tests run on Linux with nothing skipped, so gating on darwin is more accurate than the unconditional skip I originally suggested.

One small thing, take it or leave it: `stdenv.buildPlatform.isDarwin` is an unusual spelling in the tree, 17 files in `pkgs/by-name` against 2504 using `stdenv.hostPlatform.isDarwin`. Either can be argued for a test skip since tests execute on the build machine, but `hostPlatform` is the dominant convention and is what a reader will expect.

Reviewed-by: rhousand <rhousand@users.noreply.github.com>
