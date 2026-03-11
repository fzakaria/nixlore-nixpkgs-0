From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/frigate: frigate-libavformat-major-version: line 2: grep: command not found
Date: Wed, 11 Mar 2026 20:26:09 +0000
Message-ID: <499019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499019
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

frigate does not start because the script for setting `LIBAVFORMAT_VERSION_MAJOR=` is faulty in how it invokes `grep`.

### Steps to reproduce

1. Enable frigate?

### Expected behaviour

Frigate should start correctly (grep should be accessed from coreutils and even then the environment variable should not be exported if the command(s) fail)

### Screenshots

_No response_

### Relevant log output
```console
frigate[979009]: /nix/store/rzf611nrxkyvfwynhy1i9cmvlqjxlymx-frigate-libavformat-major-version: line 2: grep: command not found
frigate[978994]: Detected LIBAVFORMAT_VERSION_MAJOR=
frigate[979020]: Traceback (most recent call last):
frigate[979020]:   File "<frozen runpy>", line 198, in _run_module_as_main
frigate[979020]:   File "<frozen runpy>", line 88, in _run_code
frigate[979020]:   File "/nix/store/7znvn26h0g8p9x13xbmq2qx6vyvx6iyw-frigate-0.17.0/lib/python3.13/site-packages/frigate/__main__.py", line 12, in <module>
frigate[979020]:     from frigate.app import FrigateApp
frigate[979020]:   File "/nix/store/7znvn26h0g8p9x13xbmq2qx6vyvx6iyw-frigate-0.17.0/lib/python3.13/site-packages/frigate/app.py", line 18, in <module>
frigate[979020]:     from frigate.api.auth import hash_password
frigate[979020]:   File "/nix/store/7znvn26h0g8p9x13xbmq2qx6vyvx6iyw-frigate-0.17.0/lib/python3.13/site-packages/frigate/api/auth.py", line 29, in <module>
frigate[979020]:     from frigate.config import AuthConfig, ProxyConfig
frigate[979020]:   File "/nix/store/7znvn26h0g8p9x13xbmq2qx6vyvx6iyw-frigate-0.17.0/lib/python3.13/site-packages/frigate/config/__init__.py", line 1, in <module>
frigate[979020]:     from frigate.detectors import DetectorConfig, ModelConfig  # noqa: F401
frigate[979020]:     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
frigate[979020]:   File "/nix/store/7znvn26h0g8p9x13xbmq2qx6vyvx6iyw-frigate-0.17.0/lib/python3.13/site-packages/frigate/detectors/__init__.py", line 3, in <modul>
frigate[979020]:     from .detector_config import InputTensorEnum, ModelConfig, PixelFormatEnum  # noqa: F401
frigate[979020]:     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
frigate[979020]:   File "/nix/store/7znvn26h0g8p9x13xbmq2qx6vyvx6iyw-frigate-0.17.0/lib/python3.13/site-packages/frigate/detectors/detector_config.py", line 12, i>
frigate[979020]:     from frigate.const import DEFAULT_ATTRIBUTE_LABEL_MAP, MODEL_CACHE_DIR
frigate[979020]:   File "/nix/store/7znvn26h0g8p9x13xbmq2qx6vyvx6iyw-frigate-0.17.0/lib/python3.13/site-packages/frigate/const.py", line 72, in <module>
frigate[979020]:     LIBAVFORMAT_VERSION_MAJOR = int(os.environ.get("LIBAVFORMAT_VERSION_MAJOR", "59"))
frigate[979020]: ValueError: invalid literal for int() with base 10: ''
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.16, NixOS, 26.05 (Yarara), 26.05.20260310.8da79c2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/kygfgh1jgr89a99clnz48z2gh50zjaxf-source`

### Notify maintainers

@mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499019
