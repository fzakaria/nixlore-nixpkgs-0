From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.12.6 -> 0.20.0
Date: Thu, 16 Oct 2025 12:57:55 +0000
Message-ID: <428283.c3410777276@nixpkgs.nixlore.dev>
In-Reply-To: <428283@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283#issuecomment-3410777276
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a hash mismatch on `aarch64-darwin` for the pnpm deps (?)

I ran
```bash
nix run github:lagerstrom/nixpkgs/update_feishin#feishin
```
On `aarch64-linux`, it fails with this reason:
```
error: Cannot build '/nix/store/hy8vydjyr5qzj45a2k9r5z63v4sc14ah-feishin-0.20.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/cv7r36iys5n6x0zpwbvpzk0zxix57yly-feishin-0.20.0
       Last 25 log lines:
       > ../../out/remote/Archivo-VariableFont_wdth_wght.ttf     649.98 kB
       > ../../out/remote/Inter-VariableFont_slnt_wght.ttf       803.38 kB
       > ../../out/remote/NotoSansJP-VariableFont_wght.ttf     9,127.35 kB
       > ../../out/remote/remote.css                             214.88 kB │ gzip:  32.30 kB
       > ../../out/remote/manifest.js                              0.04 kB │ gzip:   0.06 kB │ map:      0.09 kB
       > ../../out/remote/worker.js                                0.56 kB │ gzip:   0.34 kB │ map:      2.05 kB
       > ../../out/remote/remote.js                            1,443.76 kB │ gzip: 418.31 kB │ map: 16,013.32 kB
       > 
       > (!) Some chunks are larger than 500 kB after minification. Consider:
       > - Using dynamic import() to code-split the application
       > - Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
       > - Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
       > ✓ built in 3.51s
       >   • electron-builder  version=26.0.12 os=6.17.2
       >   • loaded configuration  file=/build/source/electron-builder.yml
       >   • writing effective config  file=dist/builder-effective-config.yaml
       >   • skipped dependencies rebuild  reason=npmRebuild is set to false
       >   • packaging       platform=linux arch=arm64 electron=37.6.1 appOutDir=dist/linux-arm64-unpacked
       >   • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=/nix/store/vss8w79937pgm8sci6ryc1qz53sqiwlz-electron-unwrapped-37.6.1/libexec/electron expectedFile=electron-v37.6.1-linux-arm64.zip
       >   • copying Electron  source=/nix/store/vss8w79937pgm8sci6ryc1qz53sqiwlz-electron-unwrapped-37.6.1/libexec/electron destination=/build/source/dist/linux-arm64-unpacked
       > buildPhase completed in 49 seconds
       > Running phase: installPhase
       > cp: cannot stat 'dist/linux-unpacked/locales': No such file or directory
       > cp: cannot stat 'dist/linux-unpacked/resources': No such file or directory
       > cp: cannot stat 'dist/linux-unpacked/resources.pak': No such file or directory
```
</detaills>
