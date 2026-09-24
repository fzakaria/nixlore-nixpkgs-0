From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.23.4 -> 0.25.0
Date: Thu, 24 Sep 2026 11:32:05 +0000
Message-ID: <566371.c5813230760@nixpkgs.nixlore.dev>
In-Reply-To: <566371@nixpkgs.nixlore.dev>
References: <566371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566371#issuecomment-5813230760
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nixpkgs-review pr --package qwen-code 566371` locally, and the build fails with a Node.js heap out-of-memory error while running `tsc --build` in `packages/core`.

On my machine, Node reports 14.99 GiB total memory and a 2240 MiB V8 heap limit. The upstream `v0.24.4` build script explicitly sets `NODE_OPTIONS="--max-old-space-size=4096"` before invoking `scripts/build.js`.

Since this PR invokes `node scripts/build.js --cli-only` directly, that setting is bypassed. Do we need to account for this here?

```
[nix-shell:~/Projects/nixpkgs]$ node -e '
const os = require("node:os");
const v8 = require("node:v8");
console.log({
  os_total: os.totalmem() / 1024 / 1024 / 1024,
  constrained: process.constrainedMemory() / 1024 / 1024 / 1024,
  available: process.availableMemory() / 1024 / 1024 / 1024,
  heap_limit: v8.getHeapStatistics().heap_size_limit / 1024 / 1024,
});
'
{
  os_total: 14.99310302734375,
  constrained: 17179869184,
  available: 7.555702209472656,
  heap_limit: 2240
}

[nix-shell:~/Projects/nixpkgs]$ grep MemTotal /proc/meminfo
MemTotal:       15721408 kB
```
