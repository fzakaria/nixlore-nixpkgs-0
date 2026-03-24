From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 259.5 -> 260.1
Date: Tue, 24 Mar 2026 22:15:58 +0000
Message-ID: <501049.c4121760545@nixpkgs.nixlore.dev>
In-Reply-To: <501049@nixpkgs.nixlore.dev>
References: <501049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501049#issuecomment-4121760545
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran all 81 systemd NixOS tests against this PR locally (rebased on latest staging). This is a major success — 78 out of 81 tests pass, and none of the failures are introduced by this PR.

The three non-passing tests are all pre-existing issues that reproduce identically on master. `systemd-initrd-luks-fido2` is marked broken in nixpkgs and fails at eval time — same on master. `systemd-journal-gateway` fails because `systemd-journal-gatewayd` rejects the `--trust=` option. The same failure exists on master with the current systemd version. `systemd-initrd-vconsole` hangs at PXE boot with the VM never reaching the kernel, and has the same hang on master.

In short: zero regressions from the 259.5 to 260.1 upgrade across the entire systemd NixOS test suite.
