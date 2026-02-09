From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Mon, 09 Feb 2026 15:03:10 +0000
Message-ID: <478109.c3872261735@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-3872261735
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aanderse as an [unusual downstream user](https://github.com/finix-community/finix/blob/3c59c762c163a8565d269716fa396f76b8349a18/tests/lib/driver.nix) of the nixos testing system i would love to validate that this change doesn't bring any hard dependencies on `nspawn` - sounds like there is not, but i thought it would be great to verify :)

With this PR, the test driver gains a dependency on `pkgs.systemd` so that `systemd-nspawn` is available in its runtime `PATH`. The dependency will only be strictly needed if you use `containers.<name>` in your tests.

So, as long as you only stick to using `nodes.<name>` in your tests, you can replace the `systemd` dependency by something else, e.g. `pkgs.python3Packages.callPackage /path/to/test-driver { systemd = pkgs.hello; }`

**Update:** As depending on `pkgs.systemd` in the test driver will also bring problems for running tests on MacOS, I will revisit this issue and try to remove the dependency on systemd in cases where no `containers` are defined.

**Update to the update:** As of 7156306f4536cbcb21bea8da995ddf426dc86e2a the dependency on systemd is removed if no containers are used.
