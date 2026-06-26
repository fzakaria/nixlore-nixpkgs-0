From: "sspeaks" <sspeaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: fix indefinite build hang during electron packaging
Date: Fri, 26 Jun 2026 22:59:42 +0000
Message-ID: <535845.c4813969214@nixpkgs.nixlore.dev>
In-Reply-To: <535845@nixpkgs.nixlore.dev>
References: <535845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535845#issuecomment-4813969214
X-GitHub-Login: sspeaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Confirmed root cause + corroborating upstream issues

Following up with a precise, reproduced diagnosis (the initial description called this a "lost stream-completion event" — here's the concrete confirmation).

It's a **Node 24.16.0 stream-teardown regression**, exposed through `@electron/packager` → `extract-zip@2.0.1` → `yauzl`/`fd-slicer`.

**Mechanism.** For each archive entry, `extract-zip` runs `await stream.pipeline(readStream, writeStream)`, where `readStream` is a `yauzl.openReadStream`. On Node **24.16.0**, the read stream for a **stored (uncompressed)** entry gets `destroy()`ed *before EOF without emitting `end`/`close`*, so the `pipeline()` promise never settles and extraction stalls on that entry. (`fd-slicer`'s custom `destroy()` returns early when `_destroyed` is already set, so Node's `Readable` lifecycle never emits `close`.)

The build then hangs **forever** instead of exiting, because `app/build/build.js` keeps the event loop alive with its `---> Packaging for Ns` progress timer.

**Reproduced standalone** against the exact Electron zip (`zip -0`, stored), same `extract-zip@2.0.1`, just swapping Node:

| Node | `electron` entry (220986432 B, stored) |
|---|---|
| **18.20.8** | all 220986432 B delivered → `end`+`finish` fire → **pipeline resolves** ✅ |
| **24.16.0** | stream `destroyed` at 220921856 B (**64 KB short**), `readableEnded=false`, no `end`/`finish` → **pipeline never settles → hang** ❌ |

`strace` of the hung build agrees: the `node` process is completely idle (all libuv workers parked in `futex_do_wait`, main thread in `epoll_wait`, ~0 syscalls) with FDs open on `electron.zip` (read) and a half-written output file (write).

**Verified upstream issues** (same version + same symptom):
- [nodejs/node#63487](https://github.com/nodejs/node/issues/63487) — *"Node 24.16.0: extract-zip hangs extracting."* Same Node version, same package; pins the regression to 24.15.0 → 24.16.0, and reports it **fixed in Node 24.18.0**.
- [thejoshwolfe/yauzl#169](https://github.com/thejoshwolfe/yauzl/issues/169) — *"async iteration never starts for openReadStream on uncompressed entries."* **Fixed in yauzl 3.3.1** — but `extract-zip@2.0.1` pins old yauzl, so it stays broken.
- [thejoshwolfe/yauzl#168](https://github.com/thejoshwolfe/yauzl/pull/168) — describes the exact `fd-slicer` `destroy()` early-return that stops `close` from being emitted.

**Why it passed `nixpkgs-review` but hangs on Hydra:** the bug only exists on Node **24.16.x** (works on ≤ 24.15.0, fixed in ≥ 24.18.0). The earlier review runs almost certainly predate nixpkgs' bump to `nodejs-24.16.0`; the current build uses 24.16.0.

This PR sidesteps the whole `extract-zip`/`yauzl`/Node interaction by handing `@electron/packager` the already-unpacked dist and replacing its extract step with `fs.cpSync`, so it's robust regardless of the Node version (and drops a redundant zip → unzip round-trip).
