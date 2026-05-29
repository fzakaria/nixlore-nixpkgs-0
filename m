From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luaPackages.vicious: cannot be `require`d when added to `lua.withPackages`
Date: Fri, 29 May 2026 13:07:19 +0000
Message-ID: <525569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525569
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Details in https://discourse.nixos.org/t/can-not-require-vicious-when-added-to-lua-withpackages/



### Steps to reproduce

```bash
$ nix-shell -p "lua.withPackages (p: [p.vicious])" --command "lua -e 'print(require[[vicious]])'"
/nix/store/0ams9cbjhsb1ccphamccr55sqk4ylds4-lua-5.2.4/bin/lua: (command line):1: module 'vicious' not found:
	no field package.preload['vicious']
	no file '/nix/store/0ams9cbjhsb1ccphamccr55sqk4ylds4-lua-5.2.4/share/lua/5.2/vicious.lua'
	no file '/nix/store/0ams9cbjhsb1ccphamccr55sqk4ylds4-lua-5.2.4/share/lua/5.2/vicious/init.lua'
	no file '/nix/store/0ams9cbjhsb1ccphamccr55sqk4ylds4-lua-5.2.4/lib/lua/5.2/vicious.lua'
	no file '/nix/store/0ams9cbjhsb1ccphamccr55sqk4ylds4-lua-5.2.4/lib/lua/5.2/vicious/init.lua'
	no file './vicious.lua'
	no file '/nix/store/0ams9cbjhsb1ccphamccr55sqk4ylds4-lua-5.2.4/lib/lua/5.2/vicious.so'
	no file '/nix/store/0ams9cbjhsb1ccphamccr55sqk4ylds4-lua-5.2.4/lib/lua/5.2/loadall.so'
	no file './vicious.so'
stack traceback:
	[C]: in function 'require'
	(command line):1: in main chunk
	[C]: in ?
```

### Expected behaviour

Outputs something like `table: 0x58b111eff760`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The `installPhase` does something very weird:

https://github.com/NixOS/nixpkgs/blob/d5d05d13579974ec99d8ea36efadacc0f4884b1d/pkgs/top-level/lua-packages.nix?plain=1#L276-L280

It was written ~9 years ago, so it's probably outdated with regard to the current nixpkgs Lua ecosystem.
Passing it through `toLuaModule` doesn't help.
We should probably either package it with a RockSpec or rewrite the `installPhase`.

### System metadata

N/A

### Notify maintainers

@NixOS/lua 


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525569
