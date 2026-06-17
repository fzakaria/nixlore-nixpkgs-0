From: "hadal84" <hadal84@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] byedpi: add darwin support
Date: Wed, 17 Jun 2026 07:58:40 +0000
Message-ID: <532501.c4727464991@nixpkgs.nixlore.dev>
In-Reply-To: <532501@nixpkgs.nixlore.dev>
References: <532501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532501#issuecomment-4727464991
X-GitHub-Login: hadal84
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, the following are the build logs along with the output binary description:

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/5s0wjdffqggxqja6nvi58b6iwvamnkzk-source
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
build flags: SHELL=/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/bash
clang -D_DEFAULT_SOURCE -I. -std=c99 -O2 -Wall -Wno-unused -Wextra -Wno-unused-parameter -pedantic -c packets.c
clang -D_DEFAULT_SOURCE -I. -std=c99 -O2 -Wall -Wno-unused -Wextra -Wno-unused-parameter -pedantic -c main.c
clang -D_DEFAULT_SOURCE -I. -std=c99 -O2 -Wall -Wno-unused -Wextra -Wno-unused-parameter -pedantic -c conev.c
clang -D_DEFAULT_SOURCE -I. -std=c99 -O2 -Wall -Wno-unused -Wextra -Wno-unused-parameter -pedantic -c proxy.c
clang -D_DEFAULT_SOURCE -I. -std=c99 -O2 -Wall -Wno-unused -Wextra -Wno-unused-parameter -pedantic -c desync.c
clang -D_DEFAULT_SOURCE -I. -std=c99 -O2 -Wall -Wno-unused -Wextra -Wno-unused-parameter -pedantic -c mpool.c
clang -D_DEFAULT_SOURCE -I. -std=c99 -O2 -Wall -Wno-unused -Wextra -Wno-unused-parameter -pedantic -c extend.c
clang -o ciadpi packets.o main.o conev.o proxy.o desync.o mpool.o extend.o
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/var/nix/builds/nix-10413-4158873603/ in /nix/store/5f248nz32jd77mzbg48a1l4gbhihwp2h-byedpi-0.17.3...
patching script interpreter paths in /nix/store/5f248nz32jd77mzbg48a1l4gbhihwp2h-byedpi-0.17.3
stripping (with command strip and flags -S) in  /nix/store/5f248nz32jd77mzbg48a1l4gbhihwp2h-byedpi-0.17.3/bin
```

2 warnings in total are generated during the build phase.
a) "warning: initializer-string for character array is too long, array size is 43 but initializer has size 44"
This warning comes from the source code, and is safe to ignore. The author exactly declared the char array to be 43 chars long but C added a null terminator at the end exceeding that limit. This outcome would be exactly the same if the package was built on linux instead.
b)  "warning: 'daemon' is deprecated: first deprecated in macOS 10.5 - Use posix_spawn APIs instead." 
Byedpi uses a legacy daemon function that macOS deprecated in Snow Leopard for launchd usage, but the SDK still supports it fully for backwards unix compatibility, so no performance or compatibility is lost.

```
❯ file result/bin/ciadpi
result/bin/ciadpi: Mach-O 64-bit executable arm64
```
