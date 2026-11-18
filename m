From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.firebase-admin
Date: Wed, 18 Nov 2026 22:29:30 +0000
Message-ID: <590127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590127
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. `git checkout 04906337b6d53e8bb0eaf0470ae9f070a4d4eb55`
2. `nix build -f. python314Packages.firebase-admin --rebuild`

It seems to be a flaky RNG problem.. I was able to reproduce the issue twice in a row, but now I can't do it on demand.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
______________ TestEvaluate.test_evaluate_less_or_equal_to_approx ______________

self = <tests.test_remote_config.TestEvaluate object at 0x7ffff11f2db0>

    def test_evaluate_less_or_equal_to_approx(self):
        app = firebase_admin.get_app()
        condition = {
            'name': 'is_true',
            'condition': {
                'orCondition': {
                    'conditions': [{
                        'andCondition': {
                            'conditions': [{
                                'percent': {
                                    'percentOperator': PercentConditionOperator.LESS_OR_EQUAL.value,
                                    'seed': 'abcdef',
                                    'microPercent': 10_000_000 # 10%
                                }
                            }],
                        }
                    }]
                }
            }
        }
        default_config = {
            'dog_is_cute': True
        }

        truthy_assignments = self.evaluate_random_assignments(condition, 100000,
                                                              app, default_config)
        tolerance = 284
>       assert truthy_assignments >= 10000 - tolerance
E       assert 9687 >= (10000 - 284)

tests/test_remote_config.py:657: AssertionError
```
### Additional context

Given that the whole purpose of that test is to run an (inherently flaky) RNG, I'd consider disabling it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.14-zen1-1-zen, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/n/.config/nix/nix.conf:/home/n/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/04f3sn0kirxmfzkinfg3mw4yl51vkbsy-lix-2.96.0/share`
 - channels(n): `"nixpkgs, nixpkgs-21.11-21.11"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/n/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@jrhahn @sarahec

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
GitHub: https://github.com/NixOS/nixpkgs/issues/590127
