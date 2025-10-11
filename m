From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: Thumbnail generation fails 100% of the time on raw photos with error "samples_per_pixel not a whole number of bytes"
Date: Sat, 11 Oct 2025 15:59:39 +0000
Message-ID: <450972.c3393448580@nixpkgs.nixlore.dev>
In-Reply-To: <450972@nixpkgs.nixlore.dev>
References: <450972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450972#issuecomment-3393448580
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually getting a similar error:
```
Oct 11 00:00:08 rudolf immich[1255955]: Error: VipsJpeg: premature end of JPEG image
Oct 11 00:00:08 rudolf immich[1255955]:     at Sharp.toBuffer (/nix/store/7zxbnvnjf35vyik5b0wx2fch62sdkcbz-immich-1.144.1/lib/node_modules/immich/node_modules/.pnpm/sharp@0.34.3/node_modules/sharp/lib/output.js:163:17)
Oct 11 00:00:08 rudolf immich[1255955]:     at MediaRepository.decodeImage (/nix/store/7zxbnvnjf35vyik5b0wx2fch62sdkcbz-immich-1.144.1/lib/node_modules/immich/dist/repositories/media.repository.js:105:68)
Oct 11 00:00:08 rudolf immich[1255955]:     at MediaService.decodeImage (/nix/store/7zxbnvnjf35vyik5b0wx2fch62sdkcbz-immich-1.144.1/lib/node_modules/immich/dist/services/media.service.js:177:59)
Oct 11 00:00:08 rudolf immich[1255955]:     at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
Oct 11 00:00:08 rudolf immich[1255955]:     at async MediaService.generateImageThumbnails (/nix/store/7zxbnvnjf35vyik5b0wx2fch62sdkcbz-immich-1.144.1/lib/node_modules/immich/dist/services/media.service.js:189:44)
Oct 11 00:00:08 rudolf immich[1255955]:     at async MediaService.handleGenerateThumbnails (/nix/store/7zxbnvnjf35vyik5b0wx2fch62sdkcbz-immich-1.144.1/lib/node_modules/immich/dist/services/media.service.js:116:25)
Oct 11 00:00:08 rudolf immich[1255955]:     at async JobService.onJobStart (/nix/store/7zxbnvnjf35vyik5b0wx2fch62sdkcbz-immich-1.144.1/lib/node_modules/immich/dist/services/job.service.js:198:28)
Oct 11 00:00:08 rudolf immich[1255955]:     at async EventRepository.onEvent (/nix/store/7zxbnvnjf35vyik5b0wx2fch62sdkcbz-immich-1.144.1/lib/node_modules/immich/dist/repositories/event.repository.js:126:13)
Oct 11 00:00:08 rudolf immich[1255955]:     at async /nix/store/7zxbnvnjf35vyik5b0wx2fch62sdkcbz-immich-1.144.1/lib/node_modules/immich/node_modules/.pnpm/bullmq@5.58.5/node_modules/bullmq/dist/cjs/classes/worker.js:498:32
Oct 11 00:00:08 rudolf immich[1255955]:     at async Worker.retryIfFailed (/nix/store/7zxbnvnjf35vyik5b0wx2fch62sdkcbz-immich-1.144.1/lib/node_modules/immich/node_modules/.pnpm/bullmq@5.58.5/node_modules/bullmq/dist/cjs/classes/worker.js:776:24)
```
I initially thought reverting this change might fix it:
https://github.com/NixOS/nixpkgs/commit/5456b77d6c28c848d394b2a1c2164ce19de5ec95#diff-37e15ffb322220df0f8aa5fa22304a1f5bfc9347ce6cd0d6e33f1a0b1190998aL150-L152
But since my error doesn't involve TIFF images I'm unsure.

EDIT: Never mind, my error is probably unrelated.
