From: "CharliePrm88" <CharliePrm88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: calibre (speechd no longer installs Python bindings since "speechd: stricter deps")
Date: Thu, 22 Oct 2026 15:16:48 +0000
Message-ID: <577420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577420
X-GitHub-Login: CharliePrm88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. `nix build github:NixOS/nixpkgs/02c087f3fe673c9e317f206a627cb6b910336dbe#calibre`
2. The `installCheckPhase` fails:

```
ERROR: calibre.test_build.BuildTest.test_speech_dispatcher
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/calibre-9.16.0/src/calibre/test_build.py", line 145, in test_speech_dispatcher
    from speechd.client import SSIPClient
ModuleNotFoundError: No module named 'speechd'
Ran 726 tests in 14.6s
OK: 672  FAIL: 0  ERROR: 1  SKIP: 53
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
calibre's `speechd` input is `/nix/store/4dzynd3a6y9bzc0rmv7sqpn1152nh2x4-speech-dispatcher-0.12.1`
(drv `mhhryhns6jnyp7rjiiqamp515zsgvbc5`), the same path that's substituted from
cache.nixos.org. `nix log` of it (from cache.nixos.org):


checking for socket in -lc... yes
checking for gethostbyname in -lc... yes
checking for a Python interpreter with version >= 3.0... none
checking for espeak_Synth in -lespeak... no
...
config.status: creating src/api/python/Makefile
config.status: creating src/api/python/speechd/Makefile
config.status: creating src/api/python/speechd_config/Makefile


Resulting `$out/lib`, with no `python3.14/site-packages`:


$ ls /nix/store/4dzynd3a6y9bzc0rmv7sqpn1152nh2x4-speech-dispatcher-0.12.1/lib
libspeechd.la  libspeechd_module.la  libspeechd_module.so  libspeechd_module.so.0
libspeechd_module.so.0.0.0  libspeechd.so  libspeechd.so.2  libspeechd.so.2.6.0  pkgconfig


calibre `installCheckPhase`:


ERROR: calibre.test_build.BuildTest.test_speech_dispatcher
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/calibre-9.16.0/src/calibre/test_build.py", line 145, in test_speech_dispatcher
    from speechd.client import SSIPClient
ModuleNotFoundError: No module named 'speechd'
Ran 726 tests in 14.6s
OK: 672  FAIL: 0  ERROR: 1  SKIP: 53


With the workaround above (python added to `nativeBuildInputs`):


checking for a Python interpreter with version >= 3.0... python

$out/lib/python3.14/site-packages/speechd
$out/lib/python3.14/site-packages/speechd_config

# calibre installCheckPhase
Ran 726 tests in 15.3s
OK: 673  FAIL: 0  ERROR: 0  SKIP: 53
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/577420
