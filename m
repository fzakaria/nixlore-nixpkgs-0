From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add option to filter log output for specific systemd units
Date: Mon, 04 May 2026 05:33:06 +0000
Message-ID: <509655.c4368550444@nixpkgs.nixlore.dev>
In-Reply-To: <509655@nixpkgs.nixlore.dev>
References: <509655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509655#issuecomment-4368550444
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok. I understand that the log filtering mechanism that is introduced in this PR may not be of value for CI logs in nixpkgs. This is because someone may be updating libc which will cause e.g. the postgresql integration test to be executed and it may then fail. The maintainers of postgresql may then be looking at the test logs. They want to see that some other thing related to libc failed but if they only get the postgresql logs they may not see this. You have a fair point. In an ideal world, we create a pyramid of test driver tests. So that the postgresql test would only be executed once other more fundamental tests have succeeded. The libc update problem would then occur on these smaller lower level tests first and once the postgresql test is executed we would know that the OS & environment is already stable. 

Would it help if we globally disabled the log filtering of this PR for all nixos tests that are running in nixpkgs CI/hydra? There are various ways to implement this.

Apart from the nixpkgs CI, please also consider two other usage scenarios of the test driver where the systemd based log filtering may be more appropriate:

1. A maintainer of a nixos module from nixpkgs is refactoring their test and iterating on it locally.
2. Usage of the test driver outside of nixpkgs to test a custom package.

For the 1st scenario I think filtering by systemd service is valid since they are in a stable environment where only their changes will make a difference. They know that the environment of the test is functional and the only moving component is their service-under-test (and its dependencies) for which they get all the log output.

For the 2nd scenario I think its also valid. Assuming that a stable nixos branch is used, the test driver and vm environment will be CI tested and functional. The only unstable part is the service-under-test from outside nixpkgs for which you get all the logs via log filtering. 

@ma27 So far you have argued against the approach in this PR but not against its motivation. So I assume that you agree that the current log flood of the test driver is a problem. Do you have any other ideas how to address the log flood of the test driver to make it more accessible and save people (including nixpkgs maintainers) time when debugging? Would you rather have regex based filtering? Or do you not want any support of the test driver for log filtering at all?

You suggested systemd event based filtering but as I understand it will have the same disadvantages that this approach has e.g. some early systemd parts may randomly fail and then you will never know about it because you start listening to the logs only later. Also, once you start listening you may still get a lot of spam from background system processes that do not matter for your test.
