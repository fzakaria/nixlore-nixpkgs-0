From: "stasadev" <stasadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: 1.25.3 -> 1.25.4
Date: Wed, 02 Sep 2026 21:03:20 +0000
Message-ID: <559205.c5516364786@nixpkgs.nixlore.dev>
In-Reply-To: <559205@nixpkgs.nixlore.dev>
References: <559205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559205#issuecomment-5516364786
X-GitHub-Login: stasadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DDEV maintainer here.

I initially thought this might be related to something internal to DDEV, so I took a look. It seems, however, that the Nix package recipe (or something else in the build environment) needs to be updated to provide Go 1.27, which is required to build DDEV v1.25.4.

The build currently fails with Go 1.26.7:

From https://github.com/yvnth/nixpkgs-review-gha-fork/actions/runs/33667485070/job/100372749953

```
2026-09-02T18:30:52.3996011Z ddev> Building subPackage ./cmd/ddev
2026-09-02T18:30:52.4058192Z ddev> go: go.mod requires go >= 1.27 (running go 1.26.7; GOTOOLCHAIN=local)
2026-09-02T18:30:52.6458649Z error: Cannot build '/nix/store/7pal0rwh56i5angv3fpm4894hfrjpg5h-ddev-1.25.4.drv'.
2026-09-02T18:30:52.6458970Z        Reason: builder failed with exit code 1.
2026-09-02T18:30:52.6459128Z        Output paths:
2026-09-02T18:30:52.6459336Z          /nix/store/j21llrksf61dsmzgxhbhdxjbknan5lpx-ddev-1.25.4
2026-09-02T18:30:52.6459524Z        Last 11 log lines:
2026-09-02T18:30:52.6459653Z        > Using versionCheckHook
2026-09-02T18:30:52.6459791Z        > Running phase: unpackPhase
2026-09-02T18:30:52.6460002Z        > unpacking source archive /nix/store/nppl6nf7znn88k06ydd1g7axgw875i9a-source
2026-09-02T18:30:52.6460229Z        > source root is source
2026-09-02T18:30:52.6460365Z        > Running phase: patchPhase
2026-09-02T18:30:52.6460559Z        > patching file cli-plugins/manager/manager_unix.go
2026-09-02T18:30:52.6460763Z        > Running phase: updateAutotoolsGnuConfigScriptsPhase
2026-09-02T18:30:52.6460945Z        > Running phase: configurePhase
2026-09-02T18:30:52.6461089Z        > Running phase: buildPhase
2026-09-02T18:30:52.6461228Z        > Building subPackage ./cmd/ddev
2026-09-02T18:30:52.6461432Z        > go: go.mod requires go >= 1.27 (running go 1.26.7; GOTOOLCHAIN=local)
2026-09-02T18:30:52.6461628Z        For full logs, run:
2026-09-02T18:30:52.6462003Z          nix log /nix/store/7pal0rwh56i5angv3fpm4894hfrjpg5h-ddev-1.25.4.drv
2026-09-02T18:30:52.6468696Z error: Cannot build '/nix/store/rb3dgh6s06bgqqf9bpd5pjgasw2npdbf-review-shell.drv'.
2026-09-02T18:30:52.6469076Z        Reason: 1 dependency failed.
2026-09-02T18:30:52.6469287Z        Output paths:
2026-09-02T18:30:52.6469531Z          /nix/store/26s4b3q2klrm7rhhdd15nwribbjh5hwb-review-shell
2026-09-02T18:30:52.6762819Z 1 package failed to build:
2026-09-02T18:30:52.6763109Z ddev
```
