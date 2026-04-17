From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: Replace custom logger with python logging framework
Date: Fri, 17 Apr 2026 12:56:12 +0000
Message-ID: <509687.rc3100425026@nixpkgs.nixlore.dev>
In-Reply-To: <509687.rc3076276011@nixpkgs.nixlore.dev>
References: <509687@nixpkgs.nixlore.dev> <509687.rc3076276011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509687#discussion_r3100425026
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/logger.py b/nixos/lib/test-driver/src/test_driver/logger.py
> @@ -56,146 +61,33 @@ def log_serial(self, message: str, machine: str) -> None:
> [...]
> -    def __init__(self, outfile: Path) -> None:
> -        self.tests: dict[str, JunitXMLLogger.TestCaseState] = {
> -            "main": self.TestCaseState()
> -        }
> -        self.currentSubtest = "main"
> -        self.outfile: Path = outfile
> -        self._print_serial_logs = True
> -        atexit.register(self.close)

Created golden test for the junit xml format [here](https://github.com/NixOS/nixpkgs/pull/510884).`

It is possible that the refactoring in this PR does not provide much benefit anymore if we want to retain the format in that style. I will reevaluate that after the test got merged...
