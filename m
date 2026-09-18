From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs-slim_26.x86_64-linux
Date: Fri, 18 Sep 2026 08:58:12 +0000
Message-ID: <564449.c5727675651@nixpkgs.nixlore.dev>
In-Reply-To: <564449@nixpkgs.nixlore.dev>
References: <564449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564449#issuecomment-5727675651
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant log is from https://hydra.nixos.org/log/njhj371sv6q9b1h2lwxj49gf8yckyb6f-nodejs-slim-26.9.0.drv

```
not ok 1180 parallel/test-fs-cp-async-file-modes
  ---
  duration_ms: 156.24200
  severity: fail
  exitcode: 1
  stack: |-
    node:fs:2537
      binding.chmod(path, mode);
              ^
    
    Error: EPERM: operation not permitted, chmod '/build/node-v26.9.0/test/.tmp.1214/copy_%1/suid'
        at chmodSync (node:fs:2537:11)
        at file:///build/node-v26.9.0/test/parallel/test-fs-cp-async-file-modes.mjs:19:3
        at ModuleJob.run (node:internal/modules/esm/module_job:569:25)
        at async node:internal/modules/esm/loader:650:26
        at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:101:5) {
      errno: -1,
      code: 'EPERM',
      syscall: 'chmod',
      path: '/build/node-v26.9.0/test/.tmp.1214/copy_%1/suid'
    }
    
    Node.js v26.9.0
```
