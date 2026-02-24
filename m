From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csso-cli: fix source
Date: Tue, 24 Feb 2026 02:06:23 +0000
Message-ID: <490802.c3948456809@nixpkgs.nixlore.dev>
In-Reply-To: <490802@nixpkgs.nixlore.dev>
References: <490802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490802#issuecomment-3948456809
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does fix the source repo so merging, but also pointing out it fails to run, at least on my aarch64-darwin.
```
$ /result/bin/csso
/nix/store/jfgvfq21lvh2008kgq48wailzlfa5yvw-csso-cli-4.0.2/lib/node_modules/csso-cli/bin/csso:15
    throw e;
    ^

TypeError: this.outputHelp is not a function
    at /nix/store/jfgvfq21lvh2008kgq48wailzlfa5yvw-csso-cli-4.0.2/lib/node_modules/csso-cli/lib/index.js:329:18
    at Command.run (/nix/store/jfgvfq21lvh2008kgq48wailzlfa5yvw-csso-cli-4.0.2/lib/node_modules/csso-cli/node_modules/clap/cjs/command.cjs:174:33)
    at Object.run (/nix/store/jfgvfq21lvh2008kgq48wailzlfa5yvw-csso-cli-4.0.2/lib/node_modules/csso-cli/lib/index.js:346:30)
    at Object.<anonymous> (/nix/store/jfgvfq21lvh2008kgq48wailzlfa5yvw-csso-cli-4.0.2/lib/node_modules/csso-cli/bin/csso:6:9)
    at Module._compile (node:internal/modules/cjs/loader:1761:14)
    at Object..js (node:internal/modules/cjs/loader:1893:10)
    at Module.load (node:internal/modules/cjs/loader:1481:32)
    at Module._load (node:internal/modules/cjs/loader:1300:12)
    at TracingChannel.traceSync (node:diagnostics_channel:328:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:245:24)

Node.js v24.13.0
```
