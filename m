From: "lgrosche" <lgrosche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: Replace custom logger with python logging framework
Date: Wed, 22 Apr 2026 11:06:27 +0000
Message-ID: <509687.rc3123466930@nixpkgs.nixlore.dev>
In-Reply-To: <509687.rc3076276011@nixpkgs.nixlore.dev>
References: <509687@nixpkgs.nixlore.dev> <509687.rc3076276011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509687#discussion_r3123466930
X-GitHub-Login: lgrosche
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

I've heard a similar story from one of our customers. But they also said that they look at the failed job itself anyway. So even the failed log output inside the xml might not be as interesting. GitLab does not seem to render it for successful jobs anyway. But I'm not speaking for everyone, it would be a breaking change nonetheless. To sum this up: if it makes the lib that much more readable/maintainable, we won't be a blocker here.
