From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.13.0 -> 4.14.1
Date: Sat, 25 Apr 2026 11:57:17 +0000
Message-ID: <512685.c4319558204@nixpkgs.nixlore.dev>
In-Reply-To: <512685@nixpkgs.nixlore.dev>
References: <512685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512685#issuecomment-4319558204
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke multiple packages including `hedgedoc`, `prettier` and `outline`, here the log for hedgedoc

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/5aakpilg5l3zc8k8bx501spd1qamh4l4-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing yarnBerryConfigHook
Validating consistency between /build/source/yarn.lock and /nix/store/fbnbn1nrah2k7k15wdlr4mh8975iv4j8-offline/yarn.lock
Validating consistency of missing-hashes.json
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set enableGlobalCache to false
➤ YN0001: Error: Tried to use yarn-berry_4.yarnConfigHook (nixpkgs) which expects lockfile version 8, but found lockfile version 8
    at /nix/store/d11lzqch71y5angwrpzml5zg7k4lapgk-yarn-berry-offline-4.14.1/bin/yarn:461:17068
    at Ot.start (/nix/store/d11lzqch71y5angwrpzml5zg7k4lapgk-yarn-berry-offline-4.14.1/bin/yarn:175:2001)
    at pC.execute (/nix/store/d11lzqch71y5angwrpzml5zg7k4lapgk-yarn-berry-offline-4.14.1/bin/yarn:461:16892)
    at async pC.validateAndExecute (/nix/store/d11lzqch71y5angwrpzml5zg7k4lapgk-yarn-berry-offline-4.14.1/bin/yarn:94:787)
    at async e.run (/nix/store/d11lzqch71y5angwrpzml5zg7k4lapgk-yarn-berry-offline-4.14.1/bin/yarn:98:3263)
    at async HSt (/nix/store/d11lzqch71y5angwrpzml5zg7k4lapgk-yarn-berry-offline-4.14.1/bin/yarn:749:8138)
    at async QT (/nix/store/d11lzqch71y5angwrpzml5zg7k4lapgk-yarn-berry-offline-4.14.1/bin/yarn:750:142)
```

I suggest a revert if you don't have the solution for this.
