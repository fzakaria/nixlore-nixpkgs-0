From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.python-dbusmock
Date: Mon, 15 Dec 2025 14:11:56 +0000
Message-ID: <471037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471037
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Hydra job failing

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/316265605

### Relevant log output
```console
=================================== FAILURES ===================================
_____________________ TestNetworkManager.test_global_state _____________________

self = <tests.test_networkmanager.TestNetworkManager testMethod=test_global_state>

    def test_global_state(self):
        self.dbusmock.SetGlobalConnectionState(NMState.NM_STATE_CONNECTED_GLOBAL)
        self.assertRegex(self.read_general(), r"connected.*\sfull")
    
        self.dbusmock.SetGlobalConnectionState(NMState.NM_STATE_CONNECTED_SITE)
        self.assertRegex(self.read_general(), r"connected \(site only\).*\sfull")
    
        self.dbusmock.SetGlobalConnectionState(NMState.NM_STATE_CONNECTED_LOCAL)
        self.assertRegex(self.read_general(), r"connected \(local only\).*\sfull")
    
        self.dbusmock.SetGlobalConnectionState(NMState.NM_STATE_CONNECTING)
        self.assertRegex(self.read_general(), r"connecting.*\sfull")
    
        self.dbusmock.SetGlobalConnectionState(NMState.NM_STATE_DISCONNECTING)
        self.assertRegex(self.read_general(), r"disconnecting.*\sfull")
    
        self.dbusmock.SetGlobalConnectionState(NMState.NM_STATE_DISCONNECTED)
        self.assertRegex(self.read_general(), r"disconnected.*\sfull")
    
        self.dbusmock.SetGlobalConnectionState(NMState.NM_STATE_ASLEEP)
>       self.assertRegex(self.read_general(), r"asleep.*\sfull")
E       AssertionError: Regex didn't match: 'asleep.*\\sfull' not found in 'STATE        CONNECTIVITY  WIFI-HW  WIFI     WWAN-HW  WWAN      METERED \nnetwork off  full          missing  enabled  missing  disabled  unknown \n'

tests/test_networkmanager.py:280: AssertionError
----------------------------- Captured stderr call -----------------------------
Warning: nmcli (1.54.3) and NetworkManager (0.9.6.0) versions don't match. Restarting NetworkManager is advised.
Warning: nmcli (1.54.3) and NetworkManager (0.9.6.0) versions don't match. Restarting NetworkManager is advised.
Warning: nmcli (1.54.3) and NetworkManager (0.9.6.0) versions don't match. Restarting NetworkManager is advised.
Warning: nmcli (1.54.3) and NetworkManager (0.9.6.0) versions don't match. Restarting NetworkManager is advised.
Warning: nmcli (1.54.3) and NetworkManager (0.9.6.0) versions don't match. Restarting NetworkManager is advised.
Warning: nmcli (1.54.3) and NetworkManager (0.9.6.0) versions don't match. Restarting NetworkManager is advised.
Warning: nmcli (1.54.3) and NetworkManager (0.9.6.0) versions don't match. Restarting NetworkManager is advised.
=========================== short test summary info ============================
FAILED tests/test_networkmanager.py::TestNetworkManager::test_global_state - AssertionError: Regex didn't match: 'asleep.*\\sfull' not found in 'STATE  ...
=========== 1 failed, 141 passed, 56 skipped, 3 deselected in 43.29s ===========
```
### Additional context

_No response_

### System metadata

Not tested locally.

### Notify maintainers

@callahad
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471037
