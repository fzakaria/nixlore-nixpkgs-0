From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytr: fails to login because playwrite cannot start chromium instance
Date: Sat, 01 Aug 2026 14:51:07 +0000
Message-ID: <548103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548103
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

trying to login with pytr leads the playwrite dependency to install chromium. Since it notices NixOS as an unsupported OS, it downloads chromium for ubuntu24-x64 as a fallback.
Executing chromium fails, because it is a dynamically linked executable (see logs).

### Steps to reproduce

1. start pytr shell with `nix shell nixpkgs#pytr`
2. try to log in using `pytr login`

### Expected behaviour

Login should work. However, not sure how the problem could be fixed on a package level. Maybe the chromium version could be shipped, or patched using nix-ld or something.

### Screenshots

_No response_

### Relevant log output
```console
16:29:01 Trying to resume websession...
16:29:02 Resuming websession failed.
16:29:02 Initiating web login...
16:29:02 Retrieving AWS WAF token using Playwright...
16:29:02 BrowserType.launch: Executable doesn't exist at /home/axo/.cache/ms-playwright/chromium_headless_shell-1217/chrome-headless-shell-linux64/chrome-headless-shell
╔════════════════════════════════════════════════════════════╗
║ Looks like Playwright was just installed or updated.       ║
║ Please run the following command to download new browsers: ║
║                                                            ║
║     playwright install                                     ║
║                                                            ║
║ <3 Playwright Team                                         ║
╚════════════════════════════════════════════════════════════╝
16:29:02 Running "playwright install chromium"...
BEWARE: your OS is not officially supported by Playwright; downloading fallback build for ubuntu24.04-x64.
Downloading Chrome for Testing 147.0.7727.15 (playwright chromium v1217) from https://cdn.playwright.dev/builds/cft/147.0.7727.15/linux64/chrome-linux64.zip
170.4 MiB [====================] 100% 0.0s
Chrome for Testing 147.0.7727.15 (playwright chromium v1217) downloaded to /home/axo/.cache/ms-playwright/chromium-1217
BEWARE: your OS is not officially supported by Playwright; downloading fallback build for ubuntu24.04-x64.
Downloading FFmpeg (playwright ffmpeg v1011) from https://cdn.playwright.dev/dbazure/download/playwright/builds/ffmpeg/1011/ffmpeg-linux.zip
2.3 MiB [====================] 100% 0.0s
FFmpeg (playwright ffmpeg v1011) downloaded to /home/axo/.cache/ms-playwright/ffmpeg-1011
BEWARE: your OS is not officially supported by Playwright; downloading fallback build for ubuntu24.04-x64.
Downloading Chrome Headless Shell 147.0.7727.15 (playwright chromium-headless-shell v1217) from https://cdn.playwright.dev/builds/cft/147.0.7727.15/linux64/chrome-headless-shell-linux64.zip
112 MiB [====================] 100% 0.0s
Chrome Headless Shell 147.0.7727.15 (playwright chromium-headless-shell v1217) downloaded to /home/axo/.cache/ms-playwright/chromium_headless_shell-1217
16:29:22 Calling Playwright once more...
16:29:23 Failed to get AWS WAF token.
Traceback (most recent call last):
  File "/nix/store/x3rzklpakd27w5h9lgk9asfj39493dal-pytr-0.4.9/bin/.pytr-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/x3rzklpakd27w5h9lgk9asfj39493dal-pytr-0.4.9/lib/python3.13/site-packages/pytr/main.py", line 443, in main
    login(
    ~~~~~^
        phone_no=args.phone_no,
        ^^^^^^^^^^^^^^^^^^^^^^^
    ...<2 lines>...
        waf_token=args.waf_token,
        ^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/x3rzklpakd27w5h9lgk9asfj39493dal-pytr-0.4.9/lib/python3.13/site-packages/pytr/account.py", line 60, in login
    countdown = tr.initiate_weblogin()
  File "/nix/store/x3rzklpakd27w5h9lgk9asfj39493dal-pytr-0.4.9/lib/python3.13/site-packages/pytr/api.py", line 213, in initiate_weblogin
    self._waf_token = self._fetch_waf_token_playwright()
                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/x3rzklpakd27w5h9lgk9asfj39493dal-pytr-0.4.9/lib/python3.13/site-packages/pytr/api.py", line 144, in _fetch_waf_token_playwright
    browser = p.chromium.launch(
        headless=True,
        args=["--no-sandbox", "--disable-setuid-sandbox"],
    )
  File "/nix/store/18iigakzmnckz63nnrsncbqbmc974j9s-python3.13-playwright-1.59.0/lib/python3.13/site-packages/playwright/sync_api/_generated.py", line 15118, in launch
    self._sync(
    ~~~~~~~~~~^
        self._impl_obj.launch(
        ^^^^^^^^^^^^^^^^^^^^^^
    ...<17 lines>...
        )
        ^
    )
    ^
  File "/nix/store/18iigakzmnckz63nnrsncbqbmc974j9s-python3.13-playwright-1.59.0/lib/python3.13/site-packages/playwright/_impl/_sync_base.py", line 115, in _sync
    return task.result()
           ~~~~~~~~~~~^^
  File "/nix/store/18iigakzmnckz63nnrsncbqbmc974j9s-python3.13-playwright-1.59.0/lib/python3.13/site-packages/playwright/_impl/_browser_type.py", line 98, in launch
    await self._channel.send(
        "launch", TimeoutSettings.launch_timeout, params
    )
  File "/nix/store/18iigakzmnckz63nnrsncbqbmc974j9s-python3.13-playwright-1.59.0/lib/python3.13/site-packages/playwright/_impl/_connection.py", line 69, in send
    return await self._connection.wrap_api_call(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...<3 lines>...
    )
    ^
  File "/nix/store/18iigakzmnckz63nnrsncbqbmc974j9s-python3.13-playwright-1.59.0/lib/python3.13/site-packages/playwright/_impl/_connection.py", line 559, in wrap_api_call
    raise rewrite_error(error, f"{parsed_st['apiName']}: {error}") from None
playwright._impl._errors.TargetClosedError: BrowserType.launch: Target page, context or browser has been closed
Browser logs:

<launching> /home/axo/.cache/ms-playwright/chromium_headless_shell-1217/chrome-headless-shell-linux64/chrome-headless-shell --disable-field-trial-config --disable-background-networking --disable-background-timer-throttling --disable-backgrounding-occluded-windows --disable-back-forward-cache --disable-breakpad --disable-client-side-phishing-detection --disable-component-extensions-with-background-pages --disable-component-update --no-default-browser-check --disable-default-apps --disable-dev-shm-usage --disable-extensions --disable-features=AvoidUnnecessaryBeforeUnloadCheckSync,BoundaryEventDispatchTracksNodeRemoval,DestroyProfileOnBrowserClose,DialMediaRouteProvider,GlobalMediaControls,HttpsUpgrades,LensOverlay,MediaRouter,PaintHolding,ThirdPartyStoragePartitioning,Translate,AutoDeElevate,RenderDocument,OptimizationHints --enable-features=CDPScreenshotNewSurface --allow-pre-commit-input --disable-hang-monitor --disable-ipc-flooding-protection --disable-popup-blocking --disable-prompt-on-repost --disable-renderer-backgrounding --force-color-profile=srgb --metrics-recording-only --no-first-run --password-store=basic --use-mock-keychain --no-service-autorun --export-tagged-pdf --disable-search-engine-choice-screen --unsafely-disable-devtools-self-xss-warnings --edge-skip-compat-layer-relaunch --enable-automation --disable-infobars --disable-search-engine-choice-screen --disable-sync --enable-unsafe-swiftshader --headless --hide-scrollbars --mute-audio --blink-settings=primaryHoverType=2,availableHoverTypes=2,primaryPointerType=4,availablePointerTypes=4 --no-sandbox --no-sandbox --disable-setuid-sandbox --user-data-dir=/tmp/playwright_chromiumdev_profile-yJ5PyK --remote-debugging-pipe --no-startup-window
<launched> pid=60647
[pid=60647][err] Could not start dynamically linked executable: /home/axo/.cache/ms-playwright/chromium_headless_shell-1217/chrome-headless-shell-linux64/chrome-headless-shell
[pid=60647][err] NixOS cannot run dynamically linked executables intended for generic
[pid=60647][err] linux environments out of the box. For more information, see:
[pid=60647][err] https://nix.dev/permalink/stub-ld
Call log:
  - <launching> /home/axo/.cache/ms-playwright/chromium_headless_shell-1217/chrome-headless-shell-linux64/chrome-headless-shell --disable-field-trial-config --disable-background-networking --disable-background-timer-throttling --disable-backgrounding-occluded-windows --disable-back-forward-cache --disable-breakpad --disable-client-side-phishing-detection --disable-component-extensions-with-background-pages --disable-component-update --no-default-browser-check --disable-default-apps --disable-dev-shm-usage --disable-extensions --disable-features=AvoidUnnecessaryBeforeUnloadCheckSync,BoundaryEventDispatchTracksNodeRemoval,DestroyProfileOnBrowserClose,DialMediaRouteProvider,GlobalMediaControls,HttpsUpgrades,LensOverlay,MediaRouter,PaintHolding,ThirdPartyStoragePartitioning,Translate,AutoDeElevate,RenderDocument,OptimizationHints --enable-features=CDPScreenshotNewSurface --allow-pre-commit-input --disable-hang-monitor --disable-ipc-flooding-protection --disable-popup-blocking --disable-prompt-on-repost --disable-renderer-backgrounding --force-color-profile=srgb --metrics-recording-only --no-first-run --password-store=basic --use-mock-keychain --no-service-autorun --export-tagged-pdf --disable-search-engine-choice-screen --unsafely-disable-devtools-self-xss-warnings --edge-skip-compat-layer-relaunch --enable-automation --disable-infobars --disable-search-engine-choice-screen --disable-sync --enable-unsafe-swiftshader --headless --hide-scrollbars --mute-audio --blink-settings=primaryHoverType=2,availableHoverTypes=2,primaryPointerType=4,availablePointerTypes=4 --no-sandbox --no-sandbox --disable-setuid-sandbox --user-data-dir=/tmp/playwright_chromiumdev_profile-yJ5PyK --remote-debugging-pipe --no-startup-window
  - <launched> pid=60647
  - [pid=60647][err] Could not start dynamically linked executable: /home/axo/.cache/ms-playwright/chromium_headless_shell-1217/chrome-headless-shell-linux64/chrome-headless-shell
  - [pid=60647][err] NixOS cannot run dynamically linked executables intended for generic
  - [pid=60647][err] linux environments out of the box. For more information, see:
  - [pid=60647][err] https://nix.dev/permalink/stub-ld
  - [pid=60647] <gracefully close start>
  - [pid=60647] <kill>
  - [pid=60647] <will force kill>
  - [pid=60647] exception while trying to kill process: Error: kill ESRCH
  - [pid=60647] <process did exit: exitCode=127, signal=null>
  - [pid=60647] starting temporary directories cleanup
  - [pid=60647] finished temporary directories cleanup
  - [pid=60647] <gracefully close end>
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.05 (Yarara), 26.05.20260726.8623c4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/l2gisvk6pd5i2zn3a5cmdh8dmaghxf4s-source

### Notify maintainers

@dotlambda

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548103
