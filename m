From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cockpit-zfs
Date: Tue, 09 Jun 2026 23:57:30 +0000
Message-ID: <530137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530137
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

```nix
  services.cockpit = {
    enable = true;    
    plugins = [
     pkgs.cockpit-zfs
  ];
};
```


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/329772343

### Relevant log output

```console
Output of system rebuild:


cockpit-zfs> [@45drives/houston-common-ui]: vite v6.3.5 building for production...
cockpit-zfs> [@45drives/houston-common-ui]: transforming...
cockpit-zfs> [@45drives/houston-common-ui]: ✓ 84 modules transformed.
cockpit-zfs> [@45drives/houston-common-ui]: ✗ Build failed in 1.34s
cockpit-zfs> [@45drives/houston-common-ui]: error during build:
cockpit-zfs> [@45drives/houston-common-ui]: [vite:css] [postcss] Cannot convert undefined or null to object
cockpit-zfs> [@45drives/houston-common-ui]: file: /build/source/houston-common/houston-common-ui/lib/components/CenteredCardColumn.vue?vue&type=style&index=0&scoped=433dd0e7&lang.css:undefined:NaN
cockpit-zfs> [@45drives/houston-common-ui]:     at getTailwindConfig (file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/lib/setupTrackingContext.js:69:34)
cockpit-zfs> [@45drives/houston-common-ui]:     at file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/lib/setupTrackingContext.js:100:92
cockpit-zfs> [@45drives/houston-common-ui]:     at file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/processTailwindFeatures.js:46:11
cockpit-zfs> [@45drives/houston-common-ui]:     at plugins (file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/plugin.js:38:69)
cockpit-zfs> [@45drives/houston-common-ui]:     at LazyResult.runOnRoot (file:///build/source/.yarn/cache/postcss-npm-8.5.6-e7f126c6f3-5127cc7c91.zip/node_modules/postcss/lib/lazy-result.js:361:16)
cockpit-zfs> [@45drives/houston-common-ui]:     at LazyResult.runAsync (file:///build/source/.yarn/cache/postcss-npm-8.5.6-e7f126c6f3-5127cc7c91.zip/node_modules/postcss/lib/lazy-result.js:290:26)
cockpit-zfs> [@45drives/houston-common-ui]:     at async runPostCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:43824:21)
cockpit-zfs> [@45drives/houston-common-ui]:     at async compilePostCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:43794:18)
cockpit-zfs> [@45drives/houston-common-ui]:     at async compileCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:43649:27)
cockpit-zfs> [@45drives/houston-common-ui]:     at async Object.handler (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:42965:11)
cockpit-zfs> [@45drives/houston-common-ui]: Process exited (exit code 1), completed in 2s 552ms
cockpit-zfs> The command failed in workspace @45drives/houston-common-ui@workspace:houston-common/houston-common-ui with exit code 1
cockpit-zfs> The command failed for workspaces that are depended upon by other workspaces; can't satisfy the dependency graph
cockpit-zfs> Failed with errors in 9s 619ms
error: Cannot build '/nix/store/nfadzy63cyy08ca1cas7vs7h34yiz9dx-cockpit-zfs-1.2.27-3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/vy5wvgw88ycn2df2fh89fblpfav8qczv-cockpit-zfs-1.2.27-3
       Last 25 log lines:
       > [@45drives/houston-common-lib]:                                              ~~~~~
       > [@45drives/houston-common-lib]:
       > [@45drives/houston-common-lib]: Process exited (exit code 0), completed in 7s 62ms
       > [@45drives/houston-common-ui]: Process started
       > [@45drives/houston-common-ui]: vite v6.3.5 building for production...
       > [@45drives/houston-common-ui]: transforming...
       > [@45drives/houston-common-ui]: ✓ 84 modules transformed.
       > [@45drives/houston-common-ui]: ✗ Build failed in 1.34s
       > [@45drives/houston-common-ui]: error during build:
       > [@45drives/houston-common-ui]: [vite:css] [postcss] Cannot convert undefined or null to object
       > [@45drives/houston-common-ui]: file: /build/source/houston-common/houston-common-ui/lib/components/CenteredCardColumn.vue?vue&type=style&index=0&scoped=433dd0e7&lang.css:undefined:NaN
       > [@45drives/houston-common-ui]:     at getTailwindConfig (file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/lib/setupTrackingContext.js:69:34)
       > [@45drives/houston-common-ui]:     at file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/lib/setupTrackingContext.js:100:92
       > [@45drives/houston-common-ui]:     at file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/processTailwindFeatures.js:46:11
       > [@45drives/houston-common-ui]:     at plugins (file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/plugin.js:38:69)
       > [@45drives/houston-common-ui]:     at LazyResult.runOnRoot (file:///build/source/.yarn/cache/postcss-npm-8.5.6-e7f126c6f3-5127cc7c91.zip/node_modules/postcss/lib/lazy-result.js:361:16)
       > [@45drives/houston-common-ui]:     at LazyResult.runAsync (file:///build/source/.yarn/cache/postcss-npm-8.5.6-e7f126c6f3-5127cc7c91.zip/node_modules/postcss/lib/lazy-result.js:290:26)
       > [@45drives/houston-common-ui]:     at async runPostCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:43824:21)
       > [@45drives/houston-common-ui]:     at async compilePostCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:43794:18)
       > [@45drives/houston-common-ui]:     at async compileCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:43649:27)
       > [@45drives/houston-common-ui]:     at async Object.handler (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:42965:11)
       > [@45drives/houston-common-ui]: Process exited (exit code 1), completed in 2s 552ms
       > The command failed in workspace @45drives/houston-common-ui@workspace:houston-common/houston-common-ui with exit code 1
       > The command failed for workspaces that are depended upon by other workspaces; can't satisfy the dependency graph
       > Failed with errors in 9s 619ms
       For full logs, run:
         nix log /nix/store/nfadzy63cyy08ca1cas7vs7h34yiz9dx-cockpit-zfs-1.2.27-3.drv
error: Cannot build '/nix/store/pxqx7v7i0badhk1a33p6gh2p9wa7g4x6-cockpit-plugins.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/p6qd5hlf8f1qxbc79yn6344wk4m5x2id-cockpit-plugins
error: Build failed due to failed dependency
error: Cannot build '/nix/store/w2sinsygwjhzvhw2ryy7zx6dcdkjlshm-cockpit-share.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7mmb3k37k718sw10csy4dgl777yizcia-cockpit-share
error: Cannot build '/nix/store/8y9kni9sy6g8mf45b2lfcyf42fb6i096-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/i6jj0vg9f88vx3ik5285ljr6j7czgjy0-etc
error: Cannot build '/nix/store/2fwb5n97anfvln3b1ipgjm1a23wyr6v9-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/13dfisf0iif7z4iwjssf2z1x5xcj2hhr-activate
error: Cannot build '/nix/store/mzgrcvjx5zv8v862y3mb0wgq0z4nkkp7-nixos-system-adynamia-26.05.20260608.bd0ff2d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1s2azw993bbc4sp34fv7q0zhkik3wycl-nixos-system-adynamia-26.05.20260608.bd0ff2d
┏━ 7 Errors:
 ⋮
┃        > [@45drives/houston-common-lib]: Process exited (exit code 0), completed in 7s 62ms
┃        > [@45drives/houston-common-ui]: Process started
┃        > [@45drives/houston-common-ui]: vite v6.3.5 building for production...
┃        > [@45drives/houston-common-ui]: transforming...
┃        > [@45drives/houston-common-ui]: ✓ 84 modules transformed.
┃        > [@45drives/houston-common-ui]: ✗ Build failed in 1.34s
┃        > [@45drives/houston-common-ui]: error during build:
┃        > [@45drives/houston-common-ui]: [vite:css] [postcss] Cannot convert undefined or null to object
┃        > [@45drives/houston-common-ui]: file: /build/source/houston-common/houston-common-ui/lib/components/CenteredCardColumn.vue?vue&type=style&index=0&scoped=433dd0e7&lang.css:undefin…
┃        > [@45drives/houston-common-ui]:     at getTailwindConfig (file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/lib/setup…
┃        > [@45drives/houston-common-ui]:     at file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/lib/setupTrackingContext.js:…
┃        > [@45drives/houston-common-ui]:     at file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/processTailwindFeatures.js:4…
┃        > [@45drives/houston-common-ui]:     at plugins (file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/plugin.js:38:69)
┃        > [@45drives/houston-common-ui]:     at LazyResult.runOnRoot (file:///build/source/.yarn/cache/postcss-npm-8.5.6-e7f126c6f3-5127cc7c91.zip/node_modules/postcss/lib/lazy-result.js:…
┃        > [@45drives/houston-common-ui]:     at LazyResult.runAsync (file:///build/source/.yarn/cache/postcss-npm-8.5.6-e7f126c6f3-5127cc7c91.zip/node_modules/postcss/lib/lazy-result.js:2…
┃        > [@45drives/houston-common-ui]:     at async runPostCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modu…
┃        > [@45drives/houston-common-ui]:     at async compilePostCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_…
┃        > [@45drives/houston-common-ui]:     at async compileCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modu…
┃        > [@45drives/houston-common-ui]:     at async Object.handler (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_…
┃        > [@45drives/houston-common-ui]: Process exited (exit code 1), completed in 2s 552ms
┃        > The command failed in workspace @45drives/houston-common-ui@workspace:houston-common/houston-common-ui with exit code 1
┃        > The command failed for workspaces that are depended upon by other workspaces; can't satisfy the dependency graph
┃        > Failed with errors in 9s 619ms
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.20260608.bd0ff2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/vlq3lnsh2xij0d9blab16pq0sr09z4nl-source`
```

### Notify maintainers

@hatch01 Thanks!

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
GitHub: https://github.com/NixOS/nixpkgs/issues/530137
