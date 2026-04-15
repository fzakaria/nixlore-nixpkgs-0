From: "borisbabic" <borisbabic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-service: init at 0.1.15
Date: Wed, 15 Apr 2026 23:27:54 +0000
Message-ID: <460557.c4256368999@nixpkgs.nixlore.dev>
In-Reply-To: <460557@nixpkgs.nixlore.dev>
References: <460557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460557#issuecomment-4256368999
X-GitHub-Login: borisbabic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stremio now expects ps to be in path at times during runtime.

With `nix-shell --pure -p '(builtins.getFlake("github:NixOS/nixpkgs/pull/460557/head")).legacyPackages.x86_64-linux.stremio-service' --run stremio-service'`

I get the following output and "Video is not supported" in the stremio web interface

```
Error: spawn ps ENOENT
    at ChildProcess._handle.onexit (node:internal/child_process:285:19)
    at onErrorNT (node:internal/child_process:483:16)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
Emitted 'error' event on ChildProcess instance at:
    at ChildProcess._handle.onexit (node:internal/child_process:291:12)
    at onErrorNT (node:internal/child_process:483:16)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
  errno: -2,
  code: 'ENOENT',
  syscall: 'spawn ps',
  path: 'ps',
  spawnargs: [ '-o', 'pid', '--no-headers', '--ppid', 495538 ]
}
```  


When I add procps, ie `nix-shell --pure -p '(builtins.getFlake("github:NixOS/nixpkgs/pull/460557/head")).legacyPackages.x86_64-linux.stremio-service' procps --run stremio-service` I don't have the issue
