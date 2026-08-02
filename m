From: "Xantibody" <Xantibody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: obsidian
Date: Sun, 02 Aug 2026 15:11:20 +0000
Message-ID: <548445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548445
X-GitHub-Login: Xantibody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. On `aarch64-darwin`, check out nixpkgs at a revision containing obsidian 1.13.4 (e.g. `0b9e82138431f31772b103d3957994fb254dd5e8`).
2. Run `NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A obsidian`.
3. The build fails in `unpackPhase` with `chmod: cannot access 'Obsidian.app': No such file or directory`.

### Can Hydra reproduce this build failure?

No — obsidian is unfree, so Hydra does not build it. This is likely why the breakage went unnoticed.

### Link to Hydra build job

n/a

### Relevant log output

```
Running phase: unpackPhase
unpacking source archive /nix/store/w4cpwv0cxxrrqg3gx51a4xx05jdyghgn-Obsidian-1.13.4.dmg
...
  0%      3% 58 - Obsidian 1.13.4-universal/Obsid . Contents/Resources/obsidian.asar
...
Everything is Ok

Folders: 326
Files: 296
Alternate Streams: 920
Alternate Streams Size: 2189899
Size:       538795457
Compressed: 228041400
source root is Obsidian.app
chmod: cannot access 'Obsidian.app': No such file or directory
```

### Additional context

The darwin derivation hardcodes the source root:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ob/obsidian/package.nix#L140

```nix
sourceRoot = "${appname}.app";
```

As of 1.13.4 the DMG no longer places `Obsidian.app` at the root of the volume. `_7zz` extracts it under a versioned directory instead:

```
Obsidian 1.13.4-universal/Obsidian.app/...
```

so `sourceRoot` never exists and `unpackPhase` fails on the `chmod` that follows.

Setting `sourceRoot` to `Obsidian 1.13.4-universal/Obsidian.app` fixes the build, but that hardcodes both the version and the `-universal` suffix. Resolving it with a glob avoids re-breaking on the next release:

```nix
sourceRoot = null;
setSourceRoot = ''
  sourceRoot=$(echo */${appname}.app)
'';
```

I verified this builds and produces a working `Obsidian.app` on `aarch64-darwin`.

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
```

### Notify maintainers

@conradmearns @zaninime @kashw2 @w-lfchen @prince213

---

Disclosure per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this report was drafted with the assistance of Claude Code (Claude Opus 5). I reproduced the failure and verified the proposed fix myself before submitting.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548445
