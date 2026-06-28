From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.castopod
Date: Sun, 28 Jun 2026 02:44:12 +0000
Message-ID: <536181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536181
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A nixosTests.castopod

### Can Hydra reproduce this build failure?

Yes

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/unstable/nixos.tests.castopod.aarch64-linux

### Relevant log output
```console
subtest: Create superadmin, log in, create and upload a podcast
client: must succeed: PYTHONUNBUFFERED=1 systemd-cat -t browser-test browser-test
client # [  108.992693] browser-test[753]: Traceback (most recent call last):
client # [  108.993021] browser-test[753]:   File "/nix/store/lxpm2f30z9cbx6cywvmwhc37chc2yzx3-python3-3.13.13-env/lib/python3.13/site-packages/selenium/webdriver/common/driver_finder.py", line 67, in _binary_paths
client # [  108.993056] browser-test[753]:     output = SeleniumManager().binary_paths(self._to_args())
client # [  108.993080] browser-test[753]:   File "/nix/store/lxpm2f30z9cbx6cywvmwhc37chc2yzx3-python3-3.13.13-env/lib/python3.13/site-packages/selenium/webdriver/common/selenium_manager.py", line 47, in binary_paths
client # [  108.993101] browser-test[753]:     args = [str(self._get_binary())] + args
client # [  108.993166] browser-test[753]:                 ~~~~~~~~~~~~~~~~^^
client # [  108.993201] browser-test[753]:   File "/nix/store/lxpm2f30z9cbx6cywvmwhc37chc2yzx3-python3-3.13.13-env/lib/python3.13/site-packages/selenium/webdriver/common/selenium_manager.py", line 105, in _get_binary
client # [  108.993223] browser-test[753]:     raise WebDriverException(f"Unsupported platform/architecture combination: {sys.platform}/{arch}")
client # [  108.993244] browser-test[753]: selenium.common.exceptions.WebDriverException: Message: Unsupported platform/architecture combination: linux/aarch64
client # [  108.993266] browser-test[753]: The above exception was the direct cause of the following exception:
client # [  108.993287] browser-test[753]: Traceback (most recent call last):
client # [  109.024124] browser-test[753]:   File "/run/current-system/sw/bin/browser-test", line 18, in <module>
client # [  109.026425] browser-test[753]:     driver = Firefox(options=options, service=service)
client # [  109.032232] browser-test[753]:   File "/nix/store/lxpm2f30z9cbx6cywvmwhc37chc2yzx3-python3-3.13.13-env/lib/python3.13/site-packages/selenium/webdriver/firefox/webdriver.py", line 55, in __init__
client # [  109.033551] browser-test[753]:     if finder.get_browser_path():
client # [  109.034008] browser-test[753]:        ~~~~~~~~~~~~~~~~~~~~~~~^^
client # [  109.034449] browser-test[753]:   File "/nix/store/lxpm2f30z9cbx6cywvmwhc37chc2yzx3-python3-3.13.13-env/lib/python3.13/site-packages/selenium/webdriver/common/driver_finder.py", line 47, in get_browser_path
client # [  109.035679] browser-test[753]:     return self._binary_paths()["browser_path"]
client # [  109.040179] browser-test[753]:            ~~~~~~~~~~~~~~~~~~^^
client # [  109.041750] browser-test[753]:   File "/nix/store/lxpm2f30z9cbx6cywvmwhc37chc2yzx3-python3-3.13.13-env/lib/python3.13/site-packages/selenium/webdriver/common/driver_finder.py", line 78, in _binary_paths
client # [  109.052218] browser-test[753]:     raise NoSuchDriverException(msg) from err
client # [  109.054020] browser-test[753]: selenium.common.exceptions.NoSuchDriverException: Message: Unable to obtain driver for firefox; For documentation on this error, please visit: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors/driver_location
client: output: 
!!! Test "Create superadmin, log in, create and upload a podcast" failed with error: "command `PYTHONUNBUFFERED=1 systemd-cat -t browser-test browser-test` failed (exit code 1)"
!!! Traceback (most recent call last):
!!!   File "<string>", line 11, in <module>
!!!     client.succeed(\
!!! 
!!! RequestedAssertionFailed: command `PYTHONUNBUFFERED=1 systemd-cat -t browser-test browser-test` failed (exit code 1)
cleanup
```
### Additional context

_No response_

### System metadata

n/a

### Notify maintainers

@misuzu @AleXoundOS

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536181
