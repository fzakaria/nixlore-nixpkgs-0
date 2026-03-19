From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context7-mcp: init at 2.1.4
Date: Thu, 19 Mar 2026 14:04:00 +0000
Message-ID: <501304.r3975381218@nixpkgs.nixlore.dev>
In-Reply-To: <501304@nixpkgs.nixlore.dev>
References: <501304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501304#pullrequestreview-3975381218
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`context7-mcp` doesn't works:


```
./result/bin/context7-mcp
node:internal/modules/package_json_reader:316
  throw new ERR_MODULE_NOT_FOUND(packageName, fileURLToPath(base), null);
        ^

Error [ERR_MODULE_NOT_FOUND]: Cannot find package '@modelcontextprotocol/sdk' imported from /nix/store/18q91rmapb7wsq837jl3ll87ykjiw4dj-context7-mcp-2.1.4/lib/context7/packages/mcp/dist/index.js
    at Object.getPackageJSONURL (node:internal/modules/package_json_reader:316:9)
    at packageResolve (node:internal/modules/esm/resolve:768:81)
    at moduleResolve (node:internal/modules/esm/resolve:858:18)
    at defaultResolve (node:internal/modules/esm/resolve:990:11)
    at #cachedDefaultResolve (node:internal/modules/esm/loader:718:20)
    at #resolveAndMaybeBlockOnLoaderThread (node:internal/modules/esm/loader:735:38)
    at ModuleLoader.resolveSync (node:internal/modules/esm/loader:764:52)
    at #resolve (node:internal/modules/esm/loader:700:17)
    at ModuleLoader.getOrCreateModuleJob (node:internal/modules/esm/loader:620:35)
    at ModuleJob.syncLink (node:internal/modules/esm/module_job:143:33) {
  code: 'ERR_MODULE_NOT_FOUND'
}

Node.js v24.13.0
```

and nothing in the node_modules

```
ls -ahl result/lib/context7/packages/mcp/node_modules/
total 8.0K
dr-xr-xr-x 2 root root 4.0K Jan  1  1970 .
dr-xr-xr-x 4 root root 4.0K Jan  1  1970 ..
```
