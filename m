From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-cli: remove unnecessary xcbuild
Date: Sun, 29 Mar 2026 23:09:33 +0000
Message-ID: <502979.c4151277150@nixpkgs.nixlore.dev>
In-Reply-To: <502979@nixpkgs.nixlore.dev>
References: <502979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502979#issuecomment-4151277150
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502979`
Commit: [`dd08a056719a5ab961ab88a780704879f14ed51e`](https://github.com/NixOS/nixpkgs/commit/dd08a056719a5ab961ab88a780704879f14ed51e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd08a056719a5ab961ab88a780704879f14ed51e..pull/502979/head))
Merge: [`a98d1ada9e2c85fd2cada65109f73dd27a834199`](https://github.com/NixOS/nixpkgs/commit/a98d1ada9e2c85fd2cada65109f73dd27a834199)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23721041576

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502979-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kqziziri8a9xf0gw6c0n0f70wn5wi312-joplin-cli-3.5.1
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- joplin-cli

---

Error logs: `x86_64-darwin`

joplin-cli
<pre>➤ YN0000: ┌ Link step
Error: async hook stack has become corrupted (actual: 2254395, expected: 2254395)
----- Native stack trace -----

 1: 0x100a2f8c8 node::AsyncHooks::FailWithCorruptedAsyncStack(double) [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
 2: 0x100a2f886 node::AsyncHooks::pop_async_context(double) [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
 3: 0x1009e413f node::InternalCallbackScope::Close() [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
 4: 0x1009e45cb node::InternalMakeCallback(node::Environment*, v8::Local&lt;v8::Object&gt;, v8::Local&lt;v8::Object&gt;, v8::Local&lt;v8::Function&gt;, int, v8::Local&lt;v8::Value&gt;*, node::async_context, v8::Local&lt;v8::Value&gt;) [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
 5: 0x1009fa402 node::AsyncWrap::MakeCallback(v8::Local&lt;v8::Function&gt;, int, v8::Local&lt;v8::Value&gt;*) [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
 6: 0x100b0370a node::fs::FSReqCallback::Resolve(v8::Local&lt;v8::Value&gt;) [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
 7: 0x100b04355 node::fs::AfterNoArgs(uv_fs_s*) [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
 8: 0x100af39f8 node::MakeLibuvRequestCallback&lt;uv_fs_s, void (*)(uv_fs_s*)&gt;::Wrapper(uv_fs_s*) [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
 9: 0x110fa6be6 uv__work_done [/nix/store/1nz8nk09p0wbc81b94clcn34l73g1l07-libuv-1.52.0/lib/libuv.1.dylib]
10: 0x110fab54e uv__async_io [/nix/store/1nz8nk09p0wbc81b94clcn34l73g1l07-libuv-1.52.0/lib/libuv.1.dylib]
11: 0x110fc1ea4 uv__io_poll [/nix/store/1nz8nk09p0wbc81b94clcn34l73g1l07-libuv-1.52.0/lib/libuv.1.dylib]
12: 0x110fabf80 uv_run [/nix/store/1nz8nk09p0wbc81b94clcn34l73g1l07-libuv-1.52.0/lib/libuv.1.dylib]
13: 0x1009e4f35 node::SpinEventLoopInternal(node::Environment*) [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
14: 0x100b6033e node::NodeMainInstance::Run() [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
15: 0x100aad3ce node::Start(int, char**) [/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node]
16: 0x2049b3530 </pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- joplin-cli
