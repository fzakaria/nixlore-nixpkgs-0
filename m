From: "Adamekka" <Adamekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: 1.6.1 -> 1.6.3
Date: Fri, 02 Jan 2026 02:20:18 +0000
Message-ID: <474029.c3704342356@nixpkgs.nixlore.dev>
In-Reply-To: <474029@nixpkgs.nixlore.dev>
References: <474029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474029#issuecomment-3704342356
X-GitHub-Login: Adamekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by removing that patch, it no longer builds for me, it gives me an error
```sh
Last 25 log lines:
--
┃        > node_modules/url-join/bin/changelog: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
┃        > node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
┃        > Finished pnpmConfigHook
┃        > configurePhase completed in 31 seconds
┃        > Running phase: buildPhase
┃        >
┃        > > vesktop@1.6.3 build /build/source
┃        > > tsx scripts/build/build.mts
┃        >
┃        > Using prebuilt libvesktop binaries. Run `pnpm buildLibVesktop` and build again to build from source - see README.md for more details
┃        >   • electron-builder  version=26.0.12 os=6.18.2-cachyos
┃        >   • loaded configuration  file=package.json ("build" field)
┃        >   • writing effective config  file=dist/builder-effective-config.yaml
┃        >   • executing @electron/rebuild  electronVersion=38.7.1 arch=x64 buildFromSource=false appDir=./
┃        >   • installing native dependencies  arch=x64
┃        >   • completed installing native dependencies
┃        >   • packaging       platform=linux arch=x64 electron=38.7.1 appOutDir=dist/linux-unpacked
┃        >   • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=/nix/store/cqi61b4spx17m2426ga4bhq466ygl3vz-electron-unwrapped-38.7.1/libexec/electron expectedFile=electron-v38.7.1-linux-x64.zip
┃        >   • copying Electron  source=/nix/store/cqi61b4spx17m2426ga4bhq466ygl3vz-electron-unwrapped-38.7.1/libexec/electron destination=/build/source/dist/linux-unpacked
┃        > (node:681) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
┃        > (Use `node --trace-deprecation ...` to show where the warning was created)
┃        >   • Cannot detect repository by .git/config. Please specify "repository" in the package.json (https://docs.npmjs.com/files/package.json#repository).
┃        > Please see https://electron.build/publish
┃        >   • executing @electron/fuses  electronPath=dist/linux-unpacked/vesktop
┃        >   ⨯ EACCES: permission denied, open '/build/source/dist/linux-unpacked/vesktop'  failedTask=build stackTrace=Error: EACCES: permission denied, open '/build/source/dist/linux-unpacked/vesktop'
```
