From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: phosh on tty1
Date: Sun, 31 Aug 2025 04:14:04 +0000
Message-ID: <438592.c3239742566@nixpkgs.nixlore.dev>
In-Reply-To: <438592@nixpkgs.nixlore.dev>
References: <438592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438592#issuecomment-3239742566
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS phosh tests do take appropriate screenshots of the lockscreen, however testing on my laptop apparently doesn't cause the `timedatectl set-time` to take effect, so the test for "Saturday" never passes on my end because it's Sunday now.
However given that it still does render (as witnessed by the screenshots showing up in */tmp*) the actual changes of the PR do not seem to cause any issues.

```bash
nom shell --print-build-logs --impure --expr '((import ./. {}).callPackage (import ./nixos/tests/all-tests.nix) { callTest = builtins.getAttr "driver"; }).phosh' --command nixos-test-driver
```
