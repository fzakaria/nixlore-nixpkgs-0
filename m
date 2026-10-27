From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdktn-cli: Prune deps before installation
Date: Tue, 27 Oct 2026 21:28:48 +0000
Message-ID: <576669.c6454016684@nixpkgs.nixlore.dev>
In-Reply-To: <576669@nixpkgs.nixlore.dev>
References: <576669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576669#issuecomment-6454016684
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this breaks it.
```
❯ /nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/bin/cdktn diff $stack_name
Cannot find module 'prettier'
Require stack:
- /nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/lib/cdktn/packages/@cdktn/hcl2cdk/build/index.js
- /nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/lib/cdktn/packages/cdktn-cli/bundle/bin/cmds/handlers.js
- /nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/lib/cdktn/packages/cdktn-cli/bundle/bin/cdktn.js
Error: Cannot find module 'prettier'
Require stack:
- /nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/lib/cdktn/packages/@cdktn/hcl2cdk/build/index.js
- /nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/lib/cdktn/packages/cdktn-cli/bundle/bin/cmds/handlers.js
- /nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/lib/cdktn/packages/cdktn-cli/bundle/bin/cdktn.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1564:15)
    at wrapResolveFilename (node:internal/modules/cjs/loader:1118:27)
    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1142:10)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1169:12)
    at Module._load (node:internal/modules/cjs/loader:1341:5)
    at wrapModuleLoad (node:internal/modules/cjs/loader:261:19)
    at Module.require (node:internal/modules/cjs/loader:1674:12)
    at require (node:internal/modules/helpers:157:16)
    at Object.<anonymous> (/nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/lib/cdktn/packages/@cdktn/hcl2cdk/build/index.js:36:36)
    at Module._compile (node:internal/modules/cjs/loader:1929:14)
Collecting Debug Information...
node:internal/process/promises:394
    triggerUncaughtException(err, true /* fromPromise */);
    ^

Error: Cannot find module 'prettier'
Require stack:
- /nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/lib/cdktn/packages/@cdktn/hcl2cdk/build/index.js
- /nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/lib/cdktn/packages/cdktn-cli/bundle/bin/cmds/handlers.js
- /nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/lib/cdktn/packages/cdktn-cli/bundle/bin/cdktn.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1564:15)
    at wrapResolveFilename (node:internal/modules/cjs/loader:1118:27)
    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1142:10)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1169:12)
    at Module._load (node:internal/modules/cjs/loader:1341:5)
    at wrapModuleLoad (node:internal/modules/cjs/loader:261:19)
    at Module.require (node:internal/modules/cjs/loader:1674:12)
    at require (node:internal/modules/helpers:157:16)
    at Object.<anonymous> (/nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/lib/cdktn/packages/@cdktn/hcl2cdk/build/index.js:36:36)
    at Module._compile (node:internal/modules/cjs/loader:1929:14) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/lib/cdktn/packages/@cdktn/hcl2cdk/build/index.js',
    '/nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/lib/cdktn/packages/cdktn-cli/bundle/bin/cmds/handlers.js',
    '/nix/store/4wrlvl51bbmx81jpxhvvdij11nkrwzw6-cdktn-cli-0.24.0/lib/cdktn/packages/cdktn-cli/bundle/bin/cdktn.js'
  ]
}
```
Without the changes on this PR, it works fine. I should have some time to look at it later on in the week (along with updating to v0.25.0, which was released today).
