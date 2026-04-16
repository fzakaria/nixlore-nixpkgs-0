From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: Replace custom logger with python logging framework
Date: Thu, 16 Apr 2026 19:18:59 +0000
Message-ID: <509687.rc3095771062@nixpkgs.nixlore.dev>
In-Reply-To: <509687.rc3076276011@nixpkgs.nixlore.dev>
References: <509687@nixpkgs.nixlore.dev> <509687.rc3076276011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509687#discussion_r3095771062
X-GitHub-Login: tfc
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

Understandable. I understand that you want the gitlab-compatible XML results but maybe not care about the implementation.

It seems like we could move forward with a nice test that makes sure that we don't loose this precious functionality while we swap out the impl?
