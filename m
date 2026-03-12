From: "pjrm" <pjrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.granian: 2.6.1 -> 2.7.2
Date: Thu, 12 Mar 2026 19:56:08 +0000
Message-ID: <499209.c4049619255@nixpkgs.nixlore.dev>
In-Reply-To: <499209@nixpkgs.nixlore.dev>
References: <499209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499209#issuecomment-4049619255
X-GitHub-Login: pjrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those packages were already failing on master. When this happens, should we prevent upgrades to dependency packages?

Please verify if I am interpreting this correctly. The latest unstable build, tested on master [1823534](https://hydra.nixos.org/eval/1823534), shows multiple failures when filtering the reflex package [here](https://hydra.nixos.org/eval/1823534?filter=reflex&compare=1823524&full=). By examining the logs of [python314Packages.reflex.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.reflex.x86_64-linux), we observe the same [error](https://hydra.nixos.org/build/323866305/nixlog/1):

```
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_state.py::test_state_manager_lock_warning_threshold_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token c370e912-9...
=== 1 failed, 3509 passed, 17 skipped, 31 deselected, 76 warnings in 25.97s ====
```

Am I reading this correctly?

Also, when I ran this, I got no errors on `aarch64-linux`, which seems flaky.

Question about Hydra: Is 'unstable' targeting the master branch? I'm asking because the description states that 'unstable' maps to 'master,' but there is also an 'unstable' branch.

Thank you for the help folks 🙏
