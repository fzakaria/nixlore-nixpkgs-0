From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] electron_42: init at 42.1.0, electron_{39,40,41}: updates
Date: Sat, 16 May 2026 17:49:48 +0000
Message-ID: <517263.c4467664688@nixpkgs.nixlore.dev>
In-Reply-To: <517263@nixpkgs.nixlore.dev>
References: <517263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517263#issuecomment-4467664688
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`electron_42` and `electron_39` built fine, but somehow `electron_41` and `electron_40` show this error:
```
❯ nix build -f . electron_40
error: builder for '/nix/store/nf4wadj951x4qqznp9v235kddm2xj3af-offline.drv' failed with exit code 1;
       last 22 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/71pygcv65w9nxam1f23sz3plgngyivap-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/rpbn1wq5541y8v4lpfrzpv2v0q2waiik-yarn-4.14-support.patch
       > patching file .yarnrc.yml
       > patching file yarn.lock
       > Hunk #1 succeeded at 2 with fuzz 1.
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > CacheKey { version: 10, compression: Some(0) }
       >
       > Error fetching berry dependencies:
       >
       > The missingHashes passed to fetchYarnBerryDeps was either missing or outdated
       > and did not match the provided yarn.lock file.  Refer to the manual for more
       > information:
       >
       > https://nixos.org/manual/nixpkgs/unstable/#javascript-yarnBerry-missing-hashes
       >
       For full logs, run:
               nix log /nix/store/nf4wadj951x4qqznp9v235kddm2xj3af-offline.drv
error: 1 dependencies of derivation '/nix/store/hy1fbf34ml1vvarn74q2f31qw6zjjd8p-electron-unwrapped-40.10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lxqxqshlp0lam3l5ny8q1cb0j0ah5rwy-electron-40.10.0.drv' failed to build
```
