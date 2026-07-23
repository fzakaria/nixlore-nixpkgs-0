From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.25.0 -> 0.25.1
Date: Thu, 23 Jul 2026 14:01:04 +0000
Message-ID: <544080.c5059310755@nixpkgs.nixlore.dev>
In-Reply-To: <544080@nixpkgs.nixlore.dev>
References: <544080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544080#issuecomment-5059310755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with adding `darwin.sigtool` it still fails:
```
> freetube@0.25.1 build-release /nix/var/nix/builds/nix-46673-3955327517/source
> node _scripts/build.mjs

  • electron-builder  version=26.15.7 os=25.5.0
  • detected workspace root for project using lock file  pm=pnpm config=undefined resolved=/nix/var/nix/builds/nix-46673-3955327517/source projectDir=/nix/var/nix/builds/nix-46673-3955327517/source
  • writing effective config  file=build/builder-effective-config.yaml
  • packaging       platform=darwin arch=x64 electron=41.9.1 appOutDir=build/mac
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/var/nix/builds/nix-46673-3955327517/source/electron-dist/Electron.app destination=/nix/var/nix/builds/nix-46673-3955327517/source/build/mac/Electron.app
  • ad-hoc signing with hardenedRuntime enabled requires the com.apple.security.cs.disable-library-validation entitlement to prevent app launch failures due to library validation. See https://electron.build/>
  • signing         file=build/mac/FreeTube.app platform=darwin type=distribution identityName=- identityHash=none provisioningProfile=none
Error: Command failed: codesign --sign - --force --timestamp --options runtime --entitlements /nix/var/nix/builds/nix-46673-3955327517/source/node_modules/.pnpm/app-builder-lib@26.15.7_dmg-builder@26.15.7_el>
The following arguments were not expected: --options --timestamp
Run with --help for more information.

    at genericNodeError (node:internal/errors:985:15)
    at wrappedFn (node:internal/errors:539:14)
    at ChildProcess.exithandler (node:child_process:417:12)
    at ChildProcess.emit (node:events:509:28)
    at maybeClose (node:internal/child_process:1124:16)
    at Socket.<anonymous> (node:internal/child_process:481:11)
    at Socket.emit (node:events:509:28)
    at Pipe.<anonymous> (node:net:351:12)
 ELIFECYCLE  Command failed with exit code 1.
 ELIFECYCLE  Command failed with exit code 1.

ERROR: 'pnpm run build' failed
```
