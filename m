From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: Replace custom logger with python logging framework
Date: Mon, 13 Apr 2026 23:03:01 +0000
Message-ID: <509687.rc3076276011@nixpkgs.nixlore.dev>
In-Reply-To: <509687.patch.702adb5d708d@nixpkgs.nixlore.dev>
References: <509687@nixpkgs.nixlore.dev> <509687.patch.702adb5d708d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509687#discussion_r3076276011
X-GitHub-Login: Ma27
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

Can we keep this, please? I'd be surprised if the logging framework from Python doesn't allow custom loggers.
This is extremely valuable to have in systems like e.g. GitLab feedback on how many (sub)tests were executed (and failed) and at least at my employer there are several projects making heavy use of this.
