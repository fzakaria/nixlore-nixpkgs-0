From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.1.6-alpha.1
Date: Fri, 18 Sep 2026 00:24:27 +0000
Message-ID: <554081.c5723106370@nixpkgs.nixlore.dev>
In-Reply-To: <554081@nixpkgs.nixlore.dev>
References: <554081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554081#issuecomment-5723106370
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Now, 0.1.6-alpha.2 is out, but it doesn't pass the startup test.
>
> What is the error you are seeing after update to 0.1.6-alpha.2 ?

This one,
```fish
/nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/bin/dsh --profile 'web'
```
```console
file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/packages/boot/app-boot/lib/index.js:2738
                throw new Error(`${binName}: ${stage}: ${detail}${stack}`, { cause });
                      ^

Error: dsh: host preparation failed: node-addon-require-builtin unsupported: Unsupported/no-getter (x64 sysv getter is not a recognized this->field accessor (wide-window retry: x64 sysv getter is not a recognized this->field accessor))
```
Full stack trace
```console
    at boot (file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/
    libexec/dsh/packages/boot/app-boot/lib/index.js:2738:9)
    at async runProfile (file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/apps/cli/lib/profile-boot-BNu17Y9U.js:274:15)
    at async runCli (file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/apps/cli/lib/bin.js:207:5)
    at async file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/apps/cli/lib/bin.js:238:23 {
  [cause]: Error: node-addon-require-builtin unsupported: Unsupported/no-getter (x64 sysv getter is not a recognized this->field accessor (wide-window retry: x64 sysv getter is not a recognized this->field accessor))
      at Object.requireBuiltin (/nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/node_modules/.pnpm/node-addon-native-custom-loader@0.1.6/node_modules/node-addon-native-custom-loader/lib/index.js:559:28)
      at Object.requireBuiltin (/nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/node_modules/.pnpm/node-addon-require-builtin@0.1.6/node_modules/node-addon-require-builtin/lib/index.js:13:16)
      at internalModules (file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/packages/boot/app-boot/lib/index.js:1484:26)
      at installProfileResolution (file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/packages/boot/app-boot/lib/index.js:1551:80)
      at new PluginPackages (file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/packages/boot/app-boot/lib/index.js:1888:20)
      at Fiber.execute (file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/vendor/cordis/lib/index.js:1068:24)
      at file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/vendor/cordis/lib/index.js:1142:34
      at file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/apps/cli/lib/profile-boot-BNu17Y9U.js:278:18
      at boot (file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/packages/boot/app-boot/lib/index.js:2714:18)
      at async runProfile (file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/apps/cli/lib/profile-boot-BNu17Y9U.js:274:15)
      at async runCli (file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/apps/cli/lib/bin.js:207:5)
      at async file:///nix/store/14hc68r3133lzkdvi2qqblnr1mabsl1n-deepseek-harness-0.1.6-alpha.2/libexec/dsh/apps/cli/lib/bin.js:238:23

{
    code: 'Unsupported/no-getter',
    diagnostics: {
      mode: 'napi',
      product: 'require-builtin',
      backend: 'napi',
      binary_abi: 'napi-v9',
      node: '24.20.0',
      napi_version: 10,
      platform: 'linux',
      arch: 'x64',
      uses_node_addon_api: true,
      has_v8_context: false,
      realm_slot: 38,
      embedder_fields: 0,
      embedder_data: '',
      isolate: '',
      context: '',
      realm: '',
      realm_vptr: '',
      getter_address: '',
      getter_symbol: 'not-found',
      getter_symbol_name: '',
      getter_pattern: 'none',
      getter_image: '',
      vptr_image: '',
      offset: '',
      require_builtin_name: '',
      smoke_property: '',
      target: 'internal/modules/esm/loader',
      target_exports_ok: false,
      status: 'Unsupported/no-getter',
      result: 'unsupported',
      error: 'x64 sysv getter is not a recognized this->field accessor (wide-window retry: x64 sysv getter is not a recognized this->field accessor)'
    }
  }
}

Node.js v24.20.0
```
I think it's related to the node `--expose-internals` hack needed now.

> …. I also had an issue after updating the tool (not sure if we had the same issue, though), and resolved it by downloading the Node.js environment: [jaudiger/dotfiles@7d01bcb](https://github.com/jaudiger/dotfiles/commit/7d01bcbb24b22cdb7ba8627de4e528e181241120). It's kind of a hack, though, I know.

IIUC this is what `node --expose-internals` achieves

To me everything here is a hack since the hot-loading of plugins reaches into node internals which are seemingly undocumented. I hope this improves on the way to v1.0.
