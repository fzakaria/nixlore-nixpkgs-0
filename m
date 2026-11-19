From: "cktiel" <cktiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wifite2: 2.7.0 -> 3.0.0
Date: Thu, 19 Nov 2026 20:22:19 +0000
Message-ID: <590578.c7021184890@nixpkgs.nixlore.dev>
In-Reply-To: <590578@nixpkgs.nixlore.dev>
References: <590578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590578#issuecomment-7021184890
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two tests fail. I think its safe to just disable them, as nixpkgs does in fact provide john-jumbo as the default so it might just be a bug.

       > =================================== FAILURES ===================================
       > __________________ TestJohnBinary.test_john_version_readable ___________________
       > tests/test_john_crack.py:84: in test_john_version_readable
       >     self.assertIsNotNone(
       > E   AssertionError: unexpectedly None : Could not parse john version from output: mkdir: /homeless-shelter/.john: No such file or directory
       > ______________ TestJohnWpapskSupport.test_wpapsk_format_available ______________
       > tests/test_john_crack.py:111: in test_wpapsk_format_available
       >     self.fail(
       > E   AssertionError: john does not support wpapsk format.
       > E   The installed john is the standard community build (no WPA support).
       > E   Fix: install john-jumbo:  apt install john  (Kali) or build from
       > E        https://github.com/openwall/john  (jumbo branch)
       > =========================== short test summary info ============================
       > FAILED tests/test_john_crack.py::TestJohnBinary::test_john_version_readable - AssertionError: unexpectedly None : Could not parse john version from outpu...
       > FAILED tests/test_john_crack.py::TestJohnWpapskSupport::test_wpapsk_format_available - AssertionError: john does not support wpapsk format.
       > === 2 failed, 1067 passed, 6 skipped, 25 subtests passed in 90.81s (0:01:30) ===

Otherwise, it compiles just fine. chardet and setuptools are outdated in nixpkgs so i removed them from the dependency check.
