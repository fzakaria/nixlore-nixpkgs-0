From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich: Thumbnail generation fails 100% of the time on raw photos with error "samples_per_pixel not a whole number of bytes"
Date: Sat, 11 Oct 2025 11:44:54 +0000
Message-ID: <450972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450972
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Thumbnail generation fails for raw images, at least DNG and PEF.

### Steps to reproduce

Create an external library and add some raw photos.

### Expected behaviour

The previes of the images are created successfully on import.

### Screenshots

_No response_

### Relevant log output

```console
Oct 11 13:14:14 hetzner immich[333059]: [Nest] 333059  - 10/11/2025, 1:14:14 PM     LOG [Microservices:LibraryService] Imported 1 (undefined done so far) file(s) into library c35a1e1d-32c7-4cce-b88d-fc93232a3b4c
Oct 11 13:14:14 hetzner immich[333059]: [Nest] 333059  - 10/11/2025, 1:14:14 PM   ERROR [Microservices:{"source":"upload","id":"564e775e-e94a-4c8b-ae01-7cb21e1d6767"}] Unable to run job handler (AssetGenerateThumbnails): Error: Input file has corrupt header: tiff2vips: samples_per_pixel not a whole number of bytes
Oct 11 13:14:14 hetzner immich[333059]: Error: Input file has corrupt header: tiff2vips: samples_per_pixel not a whole number of bytes
Oct 11 13:14:14 hetzner immich[333059]:     at Sharp.toBuffer (/nix/store/31h9jc93v9q3d5ky495kx8xv1ych7i31-immich-2.0.1/lib/node_modules/immich/node_modules/.pnpm/sharp@0.34.3/node_modules/sharp/lib/output.js:163:17)
Oct 11 13:14:14 hetzner immich[333059]:     at MediaRepository.decodeImage (/nix/store/31h9jc93v9q3d5ky495kx8xv1ych7i31-immich-2.0.1/lib/node_modules/immich/dist/repositories/media.repository.js:105:68)
Oct 11 13:14:14 hetzner immich[333059]:     at MediaService.decodeImage (/nix/store/31h9jc93v9q3d5ky495kx8xv1ych7i31-immich-2.0.1/lib/node_modules/immich/dist/services/media.service.js:177:59)
Oct 11 13:14:14 hetzner immich[333059]:     at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
Oct 11 13:14:14 hetzner immich[333059]:     at async MediaService.generateImageThumbnails (/nix/store/31h9jc93v9q3d5ky495kx8xv1ych7i31-immich-2.0.1/lib/node_modules/immich/dist/services/media.service.js:189:44)
Oct 11 13:14:14 hetzner immich[333059]:     at async MediaService.handleGenerateThumbnails (/nix/store/31h9jc93v9q3d5ky495kx8xv1ych7i31-immich-2.0.1/lib/node_modules/immich/dist/services/media.service.js:116:25)
Oct 11 13:14:14 hetzner immich[333059]:     at async JobService.onJobStart (/nix/store/31h9jc93v9q3d5ky495kx8xv1ych7i31-immich-2.0.1/lib/node_modules/immich/dist/services/job.service.js:198:28)
Oct 11 13:14:14 hetzner immich[333059]:     at async EventRepository.onEvent (/nix/store/31h9jc93v9q3d5ky495kx8xv1ych7i31-immich-2.0.1/lib/node_modules/immich/dist/repositories/event.repository.js:126:13)
Oct 11 13:14:14 hetzner immich[333059]:     at async /nix/store/31h9jc93v9q3d5ky495kx8xv1ych7i31-immich-2.0.1/lib/node_modules/immich/node_modules/.pnpm/bullmq@5.58.5/node_modules/bullmq/dist/cjs/classes/worker.js:498:32
Oct 11 13:14:14 hetzner immich[333059]:     at async Worker.retryIfFailed (/nix/store/31h9jc93v9q3d5ky495kx8xv1ych7i31-immich-2.0.1/lib/node_modules/immich/node_modules/.pnpm/bullmq@5.58.5/node_modules/bullmq/dist/cjs/classes/worker.js:776:24)
```

### Additional context

This error happens only with NixOS, cannot be reproduced with other installation types: https://github.com/immich-app/immich/issues/22841

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11pre873798.c9b6fb798541`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/wbsaxnpxlhlnz7vb49sxyd1s4jcxyphi-nixos/nixos`

### Notify maintainers

@jvanbruegge

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450972
