From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luajitPackages.teal-language-server: missing runtime dependencies
Date: Wed, 25 Mar 2026 17:56:47 +0000
Message-ID: <503447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503447
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When attempting to run `luajitPackages.teal-language-server`, the following error is thrown:

```
/nix/store/7rk2ic67w77kvirns0c14151q253jxra-luajit-2.1.1741730670/bin/luajit: ...share/lua/5.1/teal_language_server/lsp_reader_writer.lua:5: module 'cjson' not found:No LuaRocks module found for cjson
        no field package.preload['cjson']
        no file '/nix/store/85rawfp571iw9wdvlc62sbfz39pg2nkf-luajit2.1-teal-language-server-0.0.5-1/share/lua/5.1/cjson.lua'
        no file '/nix/store/85rawfp571iw9wdvlc62sbfz39pg2nkf-luajit2.1-teal-language-server-0.0.5-1/share/lua/5.1/cjson/init.lua'
        no file '/nix/store/mrlfvv7m81qf28l5v51jj4k0mggp80d6-teal-language-server-luarocks-config.lua/share/lua/5.1/cjson.lua'
        no file '/nix/store/mrlfvv7m81qf28l5v51jj4k0mggp80d6-teal-language-server-luarocks-config.lua/share/lua/5.1/cjson/init.lua'
        no file '/nix/store/05fibkbhj80pkzg5r50dpwrw85yi73aj-luarocks_bootstrap-3.13.0/share/lua/5.1/cjson.lua'
        no file '/nix/store/05fibkbhj80pkzg5r50dpwrw85yi73aj-luarocks_bootstrap-3.13.0/share/lua/5.1/cjson/init.lua'
        no file '/nix/store/r983ln9kkb1p4yhhb15ddp2z3ym633md-luajit2.1-argparse-0.7.1-1/share/lua/5.1/cjson.lua'
        no file '/nix/store/r983ln9kkb1p4yhhb15ddp2z3ym633md-luajit2.1-argparse-0.7.1-1/share/lua/5.1/cjson/init.lua'
        no file '/nix/store/hg7nk39rkfhy78ipd7x839wxs1iqalld-luajit2.1-dkjson-2.8-2/share/lua/5.1/cjson.lua'
        no file '/nix/store/hg7nk39rkfhy78ipd7x839wxs1iqalld-luajit2.1-dkjson-2.8-2/share/lua/5.1/cjson/init.lua'
        no file '/nix/store/cslw6bc3l2wxn1jk1dwl3fhjba56152q-luajit2.1-inspect-3.1.3-0/share/lua/5.1/cjson.lua'
        no file '/nix/store/cslw6bc3l2wxn1jk1dwl3fhjba56152q-luajit2.1-inspect-3.1.3-0/share/lua/5.1/cjson/init.lua'
        no file '/nix/store/nd091gbh92mwllb4zcp2y558rmmcbs3l-luajit2.1-luafilesystem-1.9.0-1/share/lua/5.1/cjson.lua'
        no file '/nix/store/nd091gbh92mwllb4zcp2y558rmmcbs3l-luajit2.1-luafilesystem-1.9.0-1/share/lua/5.1/cjson/init.lua'
        no file '/nix/store/j5kjib22a9ifw4ykqkpjs71h1aimjg64-luajit2.1-lusc_luv-4.0.1-1/share/lua/5.1/cjson.lua'
        no file '/nix/store/j5kjib22a9ifw4ykqkpjs71h1aimjg64-luajit2.1-lusc_luv-4.0.1-1/share/lua/5.1/cjson/init.lua'
        no file '/nix/store/vbflan7d59v1hnks571y191rm2kkv0p1-luajit2.1-luv-1.51.0-2/share/lua/5.1/cjson.lua'
        no file '/nix/store/vbflan7d59v1hnks571y191rm2kkv0p1-luajit2.1-luv-1.51.0-2/share/lua/5.1/cjson/init.lua'
        no file '/nix/store/fl2jj4mvvb7r7vmr6pvqb9ki54w4pz8k-luajit2.1-tl-0.24.8-1/share/lua/5.1/cjson.lua'
        no file '/nix/store/fl2jj4mvvb7r7vmr6pvqb9ki54w4pz8k-luajit2.1-tl-0.24.8-1/share/lua/5.1/cjson/init.lua'
        no file '/nix/store/ns2rqprlb0dxhisl2xbb2pv99207z5yy-luajit2.1-compat53-0.14.4-1/share/lua/5.1/cjson.lua'
        no file '/nix/store/ns2rqprlb0dxhisl2xbb2pv99207z5yy-luajit2.1-compat53-0.14.4-1/share/lua/5.1/cjson/init.lua'
        no file '/nix/store/7rk2ic67w77kvirns0c14151q253jxra-luajit-2.1.1741730670/share/lua/5.1/cjson.lua'
        no file '/home/cassidy/.luarocks/share/lua/5.1/cjson.lua'
        no file '/home/cassidy/.luarocks/share/lua/5.1/cjson/init.lua'
        no file '/nix/store/85rawfp571iw9wdvlc62sbfz39pg2nkf-luajit2.1-teal-language-server-0.0.5-1/lib/lua/5.1/cjson.so'
        no file '/nix/store/mrlfvv7m81qf28l5v51jj4k0mggp80d6-teal-language-server-luarocks-config.lua/lib/lua/5.1/cjson.so'
        no file '/nix/store/05fibkbhj80pkzg5r50dpwrw85yi73aj-luarocks_bootstrap-3.13.0/lib/lua/5.1/cjson.so'
        no file '/nix/store/r983ln9kkb1p4yhhb15ddp2z3ym633md-luajit2.1-argparse-0.7.1-1/lib/lua/5.1/cjson.so'
        no file '/nix/store/hg7nk39rkfhy78ipd7x839wxs1iqalld-luajit2.1-dkjson-2.8-2/lib/lua/5.1/cjson.so'
        no file '/nix/store/cslw6bc3l2wxn1jk1dwl3fhjba56152q-luajit2.1-inspect-3.1.3-0/lib/lua/5.1/cjson.so'
        no file '/nix/store/nd091gbh92mwllb4zcp2y558rmmcbs3l-luajit2.1-luafilesystem-1.9.0-1/lib/lua/5.1/cjson.so'
        no file '/nix/store/j5kjib22a9ifw4ykqkpjs71h1aimjg64-luajit2.1-lusc_luv-4.0.1-1/lib/lua/5.1/cjson.so'
        no file '/nix/store/vbflan7d59v1hnks571y191rm2kkv0p1-luajit2.1-luv-1.51.0-2/lib/lua/5.1/cjson.so'
        no file '/nix/store/fl2jj4mvvb7r7vmr6pvqb9ki54w4pz8k-luajit2.1-tl-0.24.8-1/lib/lua/5.1/cjson.so'
        no file '/nix/store/ns2rqprlb0dxhisl2xbb2pv99207z5yy-luajit2.1-compat53-0.14.4-1/lib/lua/5.1/cjson.so'
        no file '/home/cassidy/.luarocks/lib/lua/5.1/cjson.so'
stack traceback:
        [C]: in function 'require'
        ...share/lua/5.1/teal_language_server/lsp_reader_writer.lua:5: in main chunk
        [C]: in function 'require'
        .../share/lua/5.1/teal_language_server/document_manager.lua:5: in main chunk
        [C]: in function 'require'
        ...0.5-1/share/lua/5.1/teal_language_server/env_updater.lua:4: in main chunk
        [C]: in function 'require'
        ...rver-0.0.5-1/share/lua/5.1/teal_language_server/main.lua:4: in main chunk
        [C]: in function 'require'
        ...ks/teal-language-server/0.0.5-1/bin/teal-language-server:2: in main chunk
        [C]: at 0x5558d15a1410
```

I performed an override to add `luajitPackages.cjson` to `propagatedBuildInputs`, but then it threw the same error, only this time `ltreesitter` was missing. That one doesn't seem to be included in nixpkgs.

### Steps to reproduce

Run the following command:

```bash
nix shell nixpkgs#luajitPackages.teal-language-server
```

### Expected behaviour

Teal language server runs successfully

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260316.5b2c2d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/cassidy/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/cassidy/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/cassidy/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/cassidy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/x85phs4q3mz781kfra3vb5k1kdrhvyj7-lix-2.94.0/share`
 - nixpkgs: `/nix/store/cncbwybi5fswwjkg9c76cgwm0bh6wsr9-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503447
