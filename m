From: "IntangibleW" <IntangibleW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qq: Can't login after in-application update
Date: Wed, 03 Dec 2025 11:31:49 +0000
Message-ID: <467454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467454
X-GitHub-Login: IntangibleW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

At the time of this post, the version of qq in nixpkgs is 3.2.21-2025-11-14, and in official website is 3.2.22-2025-12-03.

The first start up is normal. I can login to my account, then inevitability perform auto update by the app itself.
When it's done it will give me a prompt of whether to restart the application now. Whichever I chose it'll apply the update (now or on next startup).
After this I can't login with a blank display of login menu. (See screenshots)

### Steps to reproduce

1. Login
2. Wait for update.
3. Restart application.

### Expected behaviour

Disable in-application update, and login correctly.

### Screenshots

https://github.com/user-attachments/assets/a27d8389-acf5-4ee1-b61b-10ba03934ad1

### Relevant log output
```console
$ qq
not mini app.
version_config_filename :/home/intangiblew/.config/QQ/versions/config.json
app_package_filename :/nix/store/w72cy65rk9fm68347z4zahfidgwfdd6c-qq-3.2.21-2025-11-14/opt/QQ/resources/app/package.json
config_build_id :42086
config_base_version :3.2.21-42086
config_current_version :3.2.22-42941
app_build_version :42086
version_config_filename :/home/intangiblew/.config/QQ/versions/config.json
version_config_filename :/home/intangiblew/.config/QQ/versions/config.json
app_package_filename :/nix/store/w72cy65rk9fm68347z4zahfidgwfdd6c-qq-3.2.21-2025-11-14/opt/QQ/resources/app/package.json
app_package_filename :/nix/store/w72cy65rk9fm68347z4zahfidgwfdd6c-qq-3.2.21-2025-11-14/opt/QQ/resources/app/package.json
config_build_id :42086
config_base_version :3.2.21-42086
config_current_version :3.2.22-42941
app_build_version :42086
config_build_id :42086
config_base_version :3.2.21-42086
config_current_version :3.2.22-42941
app_build_version :42086
[preload] succeeded. /home/intangiblew/.config/QQ/versions/3.2.22-42941/major.node
[preload] succeeded. /home/intangiblew/.config/QQ/versions/3.2.22-42941/major.node
resourcesPath: /nix/store/w72cy65rk9fm68347z4zahfidgwfdd6c-qq-3.2.21-2025-11-14/opt/QQ/resources
Error occurred in handler for 'get-remote-win': Error: No handler registered for 'get-remote-win'
    at Session.<anonymous> (node:electron/js2c/browser_init:2:107137)
    at Session.emit (node:events:518:28)
(node:367954) UnhandledPromiseRejectionWarning: Error: node-loader:
Error: libX11-xcb.so.1: cannot open shared object file: No such file or directory
    at 56385 (/home/intangiblew/.config/QQ/versions/3.2.22-42941/application.asar/909.background.js:1:2118463)
    at i (/home/intangiblew/.config/QQ/versions/3.2.22-42941/application.asar/background.js:1:9261)
    at 17629 (/home/intangiblew/.config/QQ/versions/3.2.22-42941/application.asar/909.background.js:1:862080)
    at i (/home/intangiblew/.config/QQ/versions/3.2.22-42941/application.asar/background.js:1:9261)
    at 31196 (/home/intangiblew/.config/QQ/versions/3.2.22-42941/application.asar/909.background.js:1:893124)
    at i (/home/intangiblew/.config/QQ/versions/3.2.22-42941/application.asar/background.js:1:9261)
    at o (/home/intangiblew/.config/QQ/versions/3.2.22-42941/application.asar/909.background.js:1:892142)
    at Object.initWrapper (/home/intangiblew/.config/QQ/versions/3.2.22-42941/application.asar/909.background.js:1:892739)
    at new <anonymous> (/home/intangiblew/.config/QQ/versions/3.2.22-42941/application.asar/909.background.js:1:892956)
    at 51989 (/home/intangiblew/.config/QQ/versions/3.2.22-42941/application.asar/909.background.js:1:892192)
(Use `qq --trace-warnings ...` to show where the warning was created)
(node:367954) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
[367954:1203/192528.071556:ERROR:ui/events/platform/wayland/wayland_event_watcher.cc:47] libwayland: warning: queue 0x367c00ea40c0 destroyed while proxies still attached:

[367954:1203/192528.071615:ERROR:ui/events/platform/wayland/wayland_event_watcher.cc:47] libwayland:   wl_shm_pool#37 still attached
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 26.05 (Yarara), 26.05.20251130.2d293cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/3w2nr2aq2gp76nb6lh1alx6h10mwvp5d-source`

### Notify maintainers

@Bot-wxt1221 @fee1-dead @Prince213 @ryan4yin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467454
