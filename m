From: "lynatic1337" <lynatic1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: navidrome
Date: Sun, 08 Feb 2026 16:02:57 +0000
Message-ID: <481611.c3867462375@nixpkgs.nixlore.dev>
In-Reply-To: <481611@nixpkgs.nixlore.dev>
References: <481611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481611#issuecomment-3867462375
X-GitHub-Login: lynatic1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Navidrome got updated to 0.59 and builds successful now

6 days ago it built successfully but after doing a `nix flake update` (channel is nixpkgs 25.11, commit `23d72dabcb3b12469f57b37170fcbc1789bd7457`) I just got a build error again...?

```
error: builder for '/nix/store/c8swagvlw2s23354l788rnnjcq2jllp6-navidrome-0.59.0.drv' failed with exit code 1;
       last 25 log lines:
       > build/assets/workbox-window.prod.es5-B9K5rw8f.js      5.78 kB │ gzip:   2.40 kB │ map:     13.61 kB
       > build/assets/index-ASG3RMXC.js                    1,767.16 kB │ gzip: 513.41 kB │ map: 25,123.40 kB
       >
       > (!) Some chunks are larger than 500 kB after minification. Consider:
       > - Using dynamic import() to code-split the application
       > - Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
       > - Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
       > ✓ built in 12.72s
       >
       > PWA v1.1.0
       > Building src/sw.js service worker ("es" format)...
       > vite v7.1.12 building for production...
       > ✓ 1 modules transformed.
       > build/sw.mjs  0.87 kB │ gzip: 0.46 kB │ map: 2.59 kB
       > ✓ built in 8ms
       >
       > PWA v1.1.0
       > mode      injectManifest
       > format:   es
       > precache  14 entries (1798.25 KiB)
       > files generated
       >   build/sw.js
       >   build/sw.js.map
       > Building subPackage .
       > github.com/navidrome/navidrome/adapters/taglib: invalid flag in pkg-config --cflags: --define-prefix
```
