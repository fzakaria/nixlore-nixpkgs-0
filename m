From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-desktop: init at 26.07
Date: Wed, 29 Jul 2026 05:12:10 +0000
Message-ID: <543940.c5113511852@nixpkgs.nixlore.dev>
In-Reply-To: <543940@nixpkgs.nixlore.dev>
References: <543940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543940#issuecomment-5113511852
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to get this running:

Backtrace
```
$ results/gomuks-desktop-x86_64-linux/bin/gomuks-desktop --trace-warnings
Generating new default config
Saving config to /home/h7x4/.config/gomuks-desktop/gomuks-desktop.json
(node:97698) UnhandledPromiseRejectionWarning: TypeError: f.safeStorage.isAsyncEncryptionAvailable is not a function
    at xt (/nix/store/yy99wh1xzcyw808bv4gch22vlmz4bf1z-gomuks-desktop/share/gomuks-desktop/resources/app.asar/.vite/build/main.js:5:52579)
    at bt (/nix/store/yy99wh1xzcyw808bv4gch22vlmz4bf1z-gomuks-desktop/share/gomuks-desktop/resources/app.asar/.vite/build/main.js:5:51501)
    at async /nix/store/yy99wh1xzcyw808bv4gch22vlmz4bf1z-gomuks-desktop/share/gomuks-desktop/resources/app.asar/.vite/build/main.js:5:54062
    at emitUnhandledRejectionWarning (node:internal/process/promises:301:15)
    at warnWithErrorCodeUnhandledRejectionsMode (node:internal/process/promises:409:5)
    at processPromiseRejections (node:internal/process/promises:475:17)
    at process.processTicksAndRejections (node:internal/process/task_queues:106:37)
(node:97698) TypeError: f.safeStorage.isAsyncEncryptionAvailable is not a function
    at xt (/nix/store/yy99wh1xzcyw808bv4gch22vlmz4bf1z-gomuks-desktop/share/gomuks-desktop/resources/app.asar/.vite/build/main.js:5:52579)
    at bt (/nix/store/yy99wh1xzcyw808bv4gch22vlmz4bf1z-gomuks-desktop/share/gomuks-desktop/resources/app.asar/.vite/build/main.js:5:51501)
    at async /nix/store/yy99wh1xzcyw808bv4gch22vlmz4bf1z-gomuks-desktop/share/gomuks-desktop/resources/app.asar/.vite/build/main.js:5:54062

```
It seems to struggle to execute `isAsyncEncryptionAvailable`, which after some digging does not seem to have been introduced in electron until v42: https://github.com/electron/electron/commit/eb29568e451a84c14ef8a6f7b0648d86d09785bb#diff-b9234b24aff9e15a25094952f29c555a968424632473872c97ae38d674389b0e

The dependency graph from my `nixpkgs-review` output seems to suggest that the package is currently depending on electron v41?

dependency graph
```
┏━ Dependency Graph:
┃    ┌─ ↓ ✔ gomuks-web-26.07
┃    │        ┌─ ↓ ✔ flite-2.2
┃    │        ├─ ↓ ✔ chromaprint-1.6.0
┃    │        ├─ ↓ ✔ openal-soft-1.24.3
┃    │     ┌─ ↓ ✔ gst-plugins-bad-1.28.4
┃    │  ┌─ ↓ ✔ gtk4-4.22.4
┃    │  │           ┌─ ↓ ✔ llvm-21.1.8
┃    │  │        ┌─ ↓ ✔ clang-21.1.8
┃    │  │     ┌─ ↓ ✔ ffmpeg-headless-8.1.2
┃    │  │  ┌─ ↓ ✔ pipewire-1.6.8
┃    │  ├─ ↓ ✔ electron-unwrapped-41.9.1
┃    ├─ ↓ ✔ electron-41.9.1
┃    ├─ ✔ gomuks-desktop.desktop
┃    ├─ ✔ gomuks-desktop-npm-deps ⏱ 11s
┃    ├─ ⏸ nodejs-24.18.0
┃ ┌─ ✔ gomuks-desktop ⏱ 10s
┃ ✔ review-shell
```
You say you've already tested it on both NixOS and Debian, but maybe it has silently broken in a subsequent rebase? Could you retest it on your end?
