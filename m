From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: activitywatch
Date: Fri, 22 May 2026 20:42:33 +0000
Message-ID: <523146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523146
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Update to the latest unstable and rebuild.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
https://hydra.nixos.org/build/329550687/nixlog/1 is the proper log

Rebuilding fails for me before aw-webui fails (due to another, possibly unrelated package), so I don't have a full log:
aw-webui> Running phase: unpackPhase
aw-webui> unpacking source archive /nix/store/qkxj8gxhr4qmmw5599gmdpmxchd78gi0-source/aw-server-rust/aw-webui
aw-webui> source root is aw-webui
aw-webui> Running phase: patchPhase
aw-webui> applying patch /nix/store/m39jgq47asv9xygj1chv8917ik0arz0i-commit-hash.patch
aw-webui> patching file vue.config.js
aw-webui> Executing npmConfigHook
aw-webui> Configuring npm
aw-webui> Validating consistency between /build/aw-webui/package-lock.json and /nix/store/5gzgsprd72a3346bld0wn4220niqj5pl-aw-webui-0.13.2-npm-deps/package-lock.json
aw-webui> Making cache writable
aw-webui> Setting npm_config_cache to /build/cache
aw-webui> Installing dependencies
aw-webui> npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
aw-webui> npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
aw-webui> npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
aw-webui> npm warn EBADENGINE Unsupported engine {
aw-webui> npm warn EBADENGINE   package: '@achrinza/node-ipc@9.2.7',
aw-webui> npm warn EBADENGINE   required: {
aw-webui> npm warn EBADENGINE     node: '8 || 9 || 10 || 11 || 12 || 13 || 14 || 15 || 16 || 17 || 18 || 19 || 20'
aw-webui> npm warn EBADENGINE   },
aw-webui> npm warn EBADENGINE   current: { node: 'v24.15.0', npm: '11.12.1' }
aw-webui> npm warn EBADENGINE }
ariang> Running phase: unpackPhase
ariang> unpacking source archive /nix/store/dsgdjh6dwyy1gbwirpa3djhcdm724z7l-source
ariang> source root is source
ariang> Running phase: patchPhase
ariang> Executing npmConfigHook
ariang> Configuring npm
ariang> Validating consistency between /build/source/package-lock.json and /nix/store/j9gmjkqjhvsvgfb9cvq4mmzswhhgqfk2-ariang-1.3.13-npm-deps/package-lock.json
ariang> Making cache writable
aw-webui> npm warn deprecated stable@0.1.8: Modern JS already guarantees Array#sort() is a stable sort, so this library is deprecated. See the compatibility table on MDN: https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Array/sort#browser_compatibility
aw-webui> npm warn deprecated source-map-url@0.4.1: See https://github.com/lydell/source-map-url#deprecated
aw-webui> npm warn deprecated @babel/plugin-proposal-nullish-coalescing-operator@7.18.6: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-nullish-coalescing-operator instead.
aw-webui> npm warn deprecated @babel/plugin-proposal-class-properties@7.18.6: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-class-properties instead.
aw-webui> npm warn deprecated urix@0.1.0: Please see https://github.com/lydell/urix#deprecated
aw-webui> npm warn deprecated rollup-plugin-terser@7.0.2: This package has been deprecated and is no longer maintained. Please use @rollup/plugin-terser
aw-webui> npm warn deprecated resolve-url@0.2.1: https://github.com/lydell/resolve-url#deprecated
aw-webui> npm warn deprecated consolidate@0.15.1: Please upgrade to consolidate v1.0.0+ as it has been modernized with several long-awaited fixes implemented. Maintenance is supported by Forward Email at https://forwardemail.net ; follow/watch https://github.com/ladjs/consolidate for updates and release changelog
ariang> Setting npm_config_cache to /build/cache
ariang> Installing dependencies
aw-webui> npm warn deprecated source-map-resolve@0.5.3: See https://github.com/lydell/source-map-resolve#deprecated
aw-webui> npm warn deprecated w3c-hr-time@1.0.2: Use your platform's native performance.now() and performance.timeOrigin.
aw-webui> npm warn deprecated sourcemap-codec@1.4.8: Please use @jridgewell/sourcemap-codec instead
ariang> npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
ariang> npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
ariang> npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
aw-webui> npm warn deprecated uuid@3.4.0: Please upgrade  to version 7 or higher.  Older versions may use Math.random() in certain circumstances, which is known to be problematic.  See https://v8.dev/blog/math-random for details.
aw-webui> npm warn deprecated workbox-cacheable-response@6.6.0: workbox-background-sync@6.6.0
```

### Additional context

It is `aw-webui` that is failing that is a dependency of `activitywatch`, but no such package exists on nixpkgs. It's an internal dependency I guess. The hydra link to `activiywatch` failing due a dependency is this one: https://hydra.nixos.org/build/329550687

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.31, NixOS, 26.05 (Yarara), 26.05.20260515.d233902`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/bs/.config/nix/nix.conf:/nix/store/cvl3g5fgv3lnb0cqb6l8zzhwkxijkryq-plasma-workspace-6.6.5/etc/xdg/nix/nix.conf:/nix/store/5b307kxr0jpciic8qy7mc411sp0mq9qq-kglobalacceld-6.6.5/etc/xdg/nix/nix.conf:/nix/store/g3vykgdifhhw26rb6v1pc02k8cczsggf-baloo-6.26.0/etc/xdg/nix/nix.conf:/home/bs/.config/kdedefaults/nix/nix.conf:/home/bs/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/bs/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/bs/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/bs/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/bs/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9vljvnpw3fs9nnlgvg5qrllna3hv70mc-lix-2.95.2/share`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`



### Notify maintainers

@huantianad

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523146
