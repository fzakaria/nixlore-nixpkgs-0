From: "jaudiger" <jaudiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devcontainer: fix build
Date: Mon, 02 Mar 2026 14:46:43 +0000
Message-ID: <494867.c3984844741@nixpkgs.nixlore.dev>
In-Reply-To: <494867@nixpkgs.nixlore.dev>
References: <494867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494867#issuecomment-3984844741
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting a runtime crash from this change on aarch64-darwin. The node-gyp added here comes from nixpkgs top-level, which is built against another nodejs LTS. But the package pins nodejs_20 via the let binding. So node-gyp compiles
node-pty's native addon with Node 24 ABI (NODE_MODULE_VERSION 137), while the runtime wrapper executes it under Node 20 (NODE_MODULE_VERSION 115).

Here is the error I'm getting when trying to pinup a devcontainer:
```
innerError Error: Cannot find module '../build/Debug/pty.node'
Require stack:
- /nix/store/g8v1h4rjnzvhph2iqijagjpcsq0m9znb-devcontainer-0.83.0/libexec/node_modules/node-pty/lib/unixTerminal.js
- /nix/store/g8v1h4rjnzvhph2iqijagjpcsq0m9znb-devcontainer-0.83.0/libexec/node_modules/node-pty/lib/index.js
- /nix/store/g8v1h4rjnzvhph2iqijagjpcsq0m9znb-devcontainer-0.83.0/libexec/dist/spec-node/devContainersSpecCLI.js
- /nix/store/g8v1h4rjnzvhph2iqijagjpcsq0m9znb-devcontainer-0.83.0/libexec/devcontainer.js
  at Module._resolveFilename (node:internal/modules/cjs/loader:1207:15)
  at Module._load (node:internal/modules/cjs/loader:1038:27)
  at Module.require (node:internal/modules/cjs/loader:1289:19)
  at require (node:internal/modules/helpers:182:18)
  at Object.<anonymous> (/nix/store/g8v1h4rjnzvhph2iqijagjpcsq0m9znb-devcontainer-0.83.0/libexec/node_modules/node-pty/lib/unixTerminal.js:34:15)
  at Module._compile (node:internal/modules/cjs/loader:1521:14)
  at Module._extensions..js (node:internal/modules/cjs/loader:1623:10)
  at Module.load (node:internal/modules/cjs/loader:1266:32)
  at Module._load (node:internal/modules/cjs/loader:1091:12)
  at Module.require (node:internal/modules/cjs/loader:1289:19) {
code: 'MODULE_NOT_FOUND',
requireStack: [
  '/nix/store/g8v1h4rjnzvhph2iqijagjpcsq0m9znb-devcontainer-0.83.0/libexec/node_modules/node-pty/lib/unixTerminal.js',
  '/nix/store/g8v1h4rjnzvhph2iqijagjpcsq0m9znb-devcontainer-0.83.0/libexec/node_modules/node-pty/lib/index.js',
  '/nix/store/g8v1h4rjnzvhph2iqijagjpcsq0m9znb-devcontainer-0.83.0/libexec/dist/spec-node/devContainersSpecCLI.js',
  '/nix/store/g8v1h4rjnzvhph2iqijagjpcsq0m9znb-devcontainer-0.83.0/libexec/devcontainer.js'
]
}
[2026-03-02T14:22:11.903Z] @devcontainers/cli 0.83.0. Node.js v20.20.0. darwin 25.3.0 arm64.
```
I confirmed it locally by loading the addon directly with Node 20:
```bash
$ /nix/store/p67sinyz9hpn55z1vwkxlfl8ijl06ry1-nodejs-20.20.0/bin/node -e "require('.../node-pty/build/Release/pty.node')"
Error: The module '.../pty.node' was compiled against a different Node.js version using
NODE_MODULE_VERSION 137. This version of Node.js requires NODE_MODULE_VERSION 115.
```
