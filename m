From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.32 -> 3.2.34
Date: Thu, 01 Oct 2026 05:07:16 +0000
Message-ID: <564893.c5925135020@nixpkgs.nixlore.dev>
In-Reply-To: <564893@nixpkgs.nixlore.dev>
References: <564893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564893#issuecomment-5925135020
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Blocking: this does not build.** `nixpkgs-review pr 564893` fails in `unpackPhase` on `x86_64-linux`.

The new `fetchqq` FOD is named `qq-<version>-src`, which drops the archive extension. stdenv picks the unpacker by extension (`_tryDpkgDeb` requires `\.deb$`, `_tryUnpackDmg` requires `\.dmg$`), so no hook matches and the build aborts with `do not know how to unpack source archive`.

The name only needs to keep the upstream filename:
```nix
    runCommandLocal (baseNameOf url)
```
This produces `/nix/store/…-QQ_3.2.34_260924_amd64_01.deb` on x86_64-linux and `/nix/store/…-QQ_7.0.2_260924_01.dmg` on aarch64-darwin — the same names `fetchurl` produced before.

(CI could not catch this: `qq` is unfree and ofBorg skips unfree packages; `nixpkgs-review` enables `allowUnfree` by default.)

_Disclosure: this review and test run were produced with AI assistance (OpenCode / DeepSeek V4.1 Flash)._

---
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564893`
Commit: `3eef13b2c2b47fdeff52394eb0ed1e4e1cb03a76`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- qq

---

qq
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/16hmwfa9p87yr47z70nfvixim52kqvic-qq-3.2.34-2026-09-24-src
do not know how to unpack source archive /nix/store/16hmwfa9p87yr47z70nfvixim52kqvic-qq-3.2.34-2026-09-24-src</pre>
