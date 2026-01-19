From: "jmmaloney4" <jmmaloney4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_24: Tests are failing on x86_64-darwin
Date: Mon, 19 Jan 2026 17:23:36 +0000
Message-ID: <445472.c3769460234@nixpkgs.nixlore.dev>
In-Reply-To: <445472@nixpkgs.nixlore.dev>
References: <445472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445472#issuecomment-3769460234
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing the same on aarch64-darwin:
```
not ok 945 parallel/test-fs-cp-async-socket
  ---
  duration_ms: 68.16800
  severity: fail
  exitcode: 1
  stack: |-
    node:events:486
          throw er; // Unhandled 'error' event
          ^

    Error: listen EINVAL: invalid argument /nix/var/nix/builds/nix-build-nodejs-24.12.0.drv-5383-1480829145/node-v24.12.0/test/.tmp.948/copy_%1/2085.sock
        at Server.setupListenHandle [as _listen2] (node:net:1918:21)
        at listenInCluster (node:net:1997:12)
        at Server.listen (node:net:2119:5)
        at file:///nix/var/nix/builds/nix-build-nodejs-24.12.0.drv-5383-1480829145/node-v24.12.0/test/parallel/test-fs-cp-async-socket.mjs:29:10
        at ModuleJob.run (node:internal/modules/esm/module_job:413:25)
        at async onImport.tracePromise.__proto__ (node:internal/modules/esm/loader:660:26)
        at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:101:5)
    Emitted 'error' event on Server instance at:
        at emitErrorNT (node:net:1976:8)
        at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
      code: 'EINVAL',
      errno: -22,
      syscall: 'listen',
      address: '/nix/var/nix/builds/nix-build-nodejs-24.12.0.drv-5383-1480829145/node-v24.12.0/test/.tmp.948/copy_%1/2085.sock',
      port: -1
    }

    Node.js v24.12.0
  ...
```

nixpkgs: `github:nixos/nixpkgs/3327b113f2ef698d380df83fbccefad7e83d7769?narHash=sha256-MJwOjrIISfOpdI9x4C%2B5WFQXvHtOuj5mqLZ4TMEtk1M%3D`
