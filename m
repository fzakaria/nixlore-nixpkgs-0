From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] dawarich: 1.3.4 -> 1.6.1
Date: Tue, 07 Apr 2026 18:10:53 +0000
Message-ID: <507596.r4070305886@nixpkgs.nixlore.dev>
In-Reply-To: <507596@nixpkgs.nixlore.dev>
References: <507596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507596#pullrequestreview-4070305886
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests are failing due to an upstream change that somehow wasn't caught in the original PR. Fix in https://github.com/NixOS/nixpkgs/pull/507673

Validated that tests pass otherwise by cherry-picking the fix commit and re-running the tests.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507596 --additional-package dawarich.tests`
Commit: `30bfc3ca7ab2c6565a2b5bdb057701af5ea8356a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dawarich.tests.dawarich

  :white_check_mark: 1 package built:

- dawarich

---

Error logs: `x86_64-linux`

dawarich.tests.dawarich
<pre>cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.02 seconds)
Traceback (most recent call last):
  File &quot;/nix/store/ybyrilcqhb3x8qflp5aqi3r6yijy92n9-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/ybyrilcqhb3x8qflp5aqi3r6yijy92n9-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/__init__.py&quot;, line 162, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/ybyrilcqhb3x8qflp5aqi3r6yijy92n9-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 246, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/ybyrilcqhb3x8qflp5aqi3r6yijy92n9-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 204, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 56, in &lt;module&gt;
AssertionError</pre>

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
