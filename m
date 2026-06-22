From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-ci: init at 5.19.0
Date: Mon, 22 Jun 2026 11:26:35 +0000
Message-ID: <534193.c4767761923@nixpkgs.nixlore.dev>
In-Reply-To: <534193@nixpkgs.nixlore.dev>
References: <534193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534193#issuecomment-4767761923
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is failing with

```
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/h61flb4mpsq4d3ji5j30rrzx71nl3n28-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing yarnBerryConfigHook
Validating consistency between /nix/var/nix/builds/nix-38097-1836369729/source/yarn.lock and /nix/store/i15j6q6xk640wi0lixbw5hl6lxd34hrh-offline/yarn.lock
Validating consistency of missing-hashes.json
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set enableGlobalCache to false
➤ YN0001: Error: Tried to use yarn-berry_4.yarnConfigHook (nixpkgs) which expects lockfile version 8, but found lockfile version 8
    at /nix/store/s2x7vd3mcsr4gphx6ry1bqp22icfc3fk-yarn-berry-offline-4.14.1/bin/yarn:461:17068
    at Ot.start (/nix/store/s2x7vd3mcsr4gphx6ry1bqp22icfc3fk-yarn-berry-offline-4.14.1/bin/yarn:175:2001)
    at pC.execute (/nix/store/s2x7vd3mcsr4gphx6ry1bqp22icfc3fk-yarn-berry-offline-4.14.1/bin/yarn:461:16892)
    at async pC.validateAndExecute (/nix/store/s2x7vd3mcsr4gphx6ry1bqp22icfc3fk-yarn-berry-offline-4.14.1/bin/yarn:94:787)
    at async e.run (/nix/store/s2x7vd3mcsr4gphx6ry1bqp22icfc3fk-yarn-berry-offline-4.14.1/bin/yarn:98:3263)
    at async HSt (/nix/store/s2x7vd3mcsr4gphx6ry1bqp22icfc3fk-yarn-berry-offline-4.14.1/bin/yarn:749:8138)
    at async QT (/nix/store/s2x7vd3mcsr4gphx6ry1bqp22icfc3fk-yarn-berry-offline-4.14.1/bin/yarn:750:142)
```

But the yarn.lock file seems good to me. At least [it's version 8](https://github.com/DataDog/datadog-ci/blob/v5.19.0/yarn.lock). As far as I understand, this error [comes from this patch](https://github.com/NixOS/nixpkgs/blob/0d0961634fb73df92320b50242f107c447f87cf7/pkgs/by-name/ya/yarn-berry/fetcher/berry-4-offline.patch#L9).

Could there be an issue with the patch? @yuyuyureka Artificially bumping the yarn.lock to version 9 made the build succeed:

```diff
 __metadata:
-  version: 8
+  version: 9
   cacheKey: 10
```
