From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdktf-cli: fix version
Date: Fri, 28 Nov 2025 13:31:42 +0000
Message-ID: <465006.c3589359373@nixpkgs.nixlore.dev>
In-Reply-To: <465006@nixpkgs.nixlore.dev>
References: <465006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465006#issuecomment-3589359373
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm adding versionCheckHook broke this for me on darwin: it tries to create a directory in /var/empty when it runs the check, and fails:
```
Did not find version 0.21.0 in the output of the command /nix/store/iqdlyrsn22lc7yh2h7wxqpar56s1mwly-cdktf-cli-0.21.0/bin/cdktf --version
{{storeDir}}/lib/node_modules/cdktf-cli/bundle/bin/cdktf.js:2
GFS4: `),console.error(e)});Ge[je]||(bS=global[je]||[],AS(Ge,bS),Ge.close=function(e){function t(n,r){return e.call(Ge,n,function(i){i||yS(),typeof r=="function"&&r.apply(this,argument>
                                                                                                                                                                                        >

Error: EPERM: operation not permitted, mkdir '/var/empty/.terraform.d'
    at Object.mkdirSync (node:fs:1363:26)
    at Lm ({{storeDir}}/lib/node_modules/cdktf-cli/bundle/bin/cdktf.js:2:7020)
    at Object.Lm ({{storeDir}}/lib/node_modules/cdktf-cli/bundle/bin/cdktf.js:2:7104)
    at i2e ({{storeDir}}/lib/node_modules/cdktf-cli/bundle/bin/cdktf.js:75:1546)
    at Object.<anonymous> ({{storeDir}}/lib/node_modules/cdktf-cli/bundle/bin/cdktf.js:75:1631)
    at Module._compile (node:internal/modules/cjs/loader:1706:14)
    at Object..js (node:internal/modules/cjs/loader:1839:10)
    at Module.load (node:internal/modules/cjs/loader:1441:32)
    at Function._load (node:internal/modules/cjs/loader:1263:12)
    at TracingChannel.traceSync (node:diagnostics_channel:328:14) {
  errno: -1,
  code: 'EPERM',
  syscall: 'mkdir',
  path: '/var/empty/.terraform.d'
}
```
I thought this would be an easy fix, and just running `export CDKTF_DISABLE_PLUGIN_CACHE_ENV=1` would stop it (similar to what we already do to stop it from writing checkpoints to /var/empty), but it didn't help.
