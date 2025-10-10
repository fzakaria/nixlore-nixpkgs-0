From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpattern: add darwin support
Date: Fri, 10 Oct 2025 15:28:48 +0000
Message-ID: <450538.c3390776876@nixpkgs.nixlore.dev>
In-Reply-To: <450538@nixpkgs.nixlore.dev>
References: <450538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450538#issuecomment-3390776876
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Love that you're working on the port of fallout. :)

I am currently unable to build on darwin:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450538`
Commit: `a034f9a02c8ab8a1b3af7c1144c25da63fc60279`

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- fpattern
- fpattern.dev

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- fpattern
- fpattern.dev

---

Error logs: `x86_64-darwin`

fpattern
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4afy7d3v5gqkzh7xng23lqj1jkiz7rdv-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
fpattern.c:86:3: error: Cannot ascertain the O/S from predefined macros
   86 |  #error Cannot ascertain the O/S from predefined macros
      |   ^
1 error generated.</pre>

---

Error logs: `aarch64-darwin`

fpattern
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4afy7d3v5gqkzh7xng23lqj1jkiz7rdv-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
fpattern.c:86:3: error: Cannot ascertain the O/S from predefined macros
   86 |  #error Cannot ascertain the O/S from predefined macros
      |   ^
1 error generated.</pre>

Are there patching / upstream fixes required to get this working on darwin?
