From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: playwright-driver.browsers: Chromium and WebKit are broken
Date: Sun, 05 Apr 2026 23:53:57 +0000
Message-ID: <507112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507112
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Error when using Chromium:
```
Error: i.parse: Target page, context or browser has been closed
Browser logs:

<launching> /nix/store/ys5hrp8fq4w5fiifw7jiqs6axffskav8-playwright-browsers/chromium-1208/chrome-linux64/chrome --disable-field-trial-config --disable-background-networking --disable-background-timer-throttling --disable-backgrounding-occluded-windows --disable-back-forward-cache --disable-breakpad --disable-client-side-phishing-detection --disable-component-extensions-with-background-pages --disable-component-update --no-default-browser-check --disable-default-apps --disable-dev-shm-usage --disable-extensions --disable-features=AvoidUnnecessaryBeforeUnloadCheckSync,BoundaryEventDispatchTracksNodeRemoval,DestroyProfileOnBrowserClose,DialMediaRouteProvider,GlobalMediaControls,HttpsUpgrades,LensOverlay,MediaRouter,PaintHolding,ThirdPartyStoragePartitioning,Translate,AutoDeElevate,RenderDocument,OptimizationHints --enable-features=CDPScreenshotNewSurface --allow-pre-commit-input --disable-hang-monitor --disable-ipc-flooding-protection --disable-popup-blocking --disable-prompt-on-repost --disable-renderer-backgrounding --force-color-profile=srgb --metrics-recording-only --no-first-run --password-store=basic --use-mock-keychain --no-service-autorun --export-tagged-pdf --disable-search-engine-choice-screen --unsafely-disable-devtools-self-xss-warnings --edge-skip-compat-layer-relaunch --enable-automation --disable-infobars --disable-search-engine-choice-screen --disable-sync --enable-unsafe-swiftshader --no-sandbox --user-data-dir=/tmp/nix-shell-6wna1nj4hnjrjqc2k5adk7yi8w/build-top-51mzmdx8qqjzrna8b1bq1k6lbl/playwright_chromiumdev_profile-DlSCEb --remote-debugging-pipe --no-startup-window
<launched> pid=123753
[pid=123753][err] [0405/164848.226452:ERROR:third_party/crashpad/crashpad/util/process/process_memory_range.cc:75] read out of range
Call log:
  - <launching> /nix/store/ys5hrp8fq4w5fiifw7jiqs6axffskav8-playwright-browsers/chromium-1208/chrome-linux64/chrome --disable-field-trial-config --disable-background-networking --disable-background-timer-throttling --disable-backgrounding-occluded-windows --disable-back-forward-cache --disable-breakpad --disable-client-side-phishing-detection --disable-component-extensions-with-background-pages --disable-component-update --no-default-browser-check --disable-default-apps --disable-dev-shm-usage --disable-extensions --disable-features=AvoidUnnecessaryBeforeUnloadCheckSync,BoundaryEventDispatchTracksNodeRemoval,DestroyProfileOnBrowserClose,DialMediaRouteProvider,GlobalMediaControls,HttpsUpgrades,LensOverlay,MediaRouter,PaintHolding,ThirdPartyStoragePartitioning,Translate,AutoDeElevate,RenderDocument,OptimizationHints --enable-features=CDPScreenshotNewSurface --allow-pre-commit-input --disable-hang-monitor --disable-ipc-flooding-protection --disable-popup-blocking --disable-prompt-on-repost --disable-renderer-backgrounding --force-color-profile=srgb --metrics-recording-only --no-first-run --password-store=basic --use-mock-keychain --no-service-autorun --export-tagged-pdf --disable-search-engine-choice-screen --unsafely-disable-devtools-self-xss-warnings --edge-skip-compat-layer-relaunch --enable-automation --disable-infobars --disable-search-engine-choice-screen --disable-sync --enable-unsafe-swiftshader --no-sandbox --user-data-dir=/tmp/nix-shell-6wna1nj4hnjrjqc2k5adk7yi8w/build-top-51mzmdx8qqjzrna8b1bq1k6lbl/playwright_chromiumdev_profile-DlSCEb --remote-debugging-pipe --no-startup-window
  - <launched> pid=123753
  - [pid=123753][err] [0405/164848.226452:ERROR:third_party/crashpad/crashpad/util/process/process_memory_range.cc:75] read out of range
  - [pid=123753] <gracefully close start>
  - [pid=123753] <kill>
  - [pid=123753] <will force kill>
  - [pid=123753] <process did exit: exitCode=null, signal=SIGTRAP>
  - [pid=123753] starting temporary directories cleanup
  - [pid=123753] finished temporary directories cleanup
  - [pid=123753] <gracefully close end>
```
Error when using WebKit:
```
Error: i.parse: Target page, context or browser has been closed
Browser logs:

<launching> /nix/store/ys5hrp8fq4w5fiifw7jiqs6axffskav8-playwright-browsers/webkit-2248/pw_run.sh --inspector-pipe --no-startup-window
<launched> pid=123917
[pid=123917][err] Cannot find a MiniBrowser.app in neither location
Call log:
  - <launching> /nix/store/ys5hrp8fq4w5fiifw7jiqs6axffskav8-playwright-browsers/webkit-2248/pw_run.sh --inspector-pipe --no-startup-window
  - <launched> pid=123917
  - [pid=123917][err] Cannot find a MiniBrowser.app in neither location
  - [pid=123917] <gracefully close start>
  - [pid=123917] <kill>
  - [pid=123917] <will force kill>
  - [pid=123917] exception while trying to kill process: Error: kill ESRCH
  - [pid=123917] <process did exit: exitCode=1, signal=null>
  - [pid=123917] starting temporary directories cleanup
  - [pid=123917] finished temporary directories cleanup
  - [pid=123917] <gracefully close end>
```
### Steps to reproduce
```shell
nix-shell -p playwright-test playwright-driver.browsers --run 'playwright cr https://nixos.org'
```
### Expected behaviour

Runs.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

#433406 #429629

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.78, NixOS, 25.11 (Xantusia), 25.11.20260401.bcd464c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ulysses/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ulysses/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/ulysses/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ulysses/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ulysses/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/yhxr3nnfw197ghny11zj96d2yysdxc6p-lix-2.94.1/share`
 - nixpkgs: `/nix/store/4fs75lk37ssknyq7m39hals581izzd3i-source`

### Notify maintainers

@kalekseev @nycodeghg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507112
