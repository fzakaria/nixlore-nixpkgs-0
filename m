From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: fix ignorePatterns error
Date: Mon, 09 Mar 2026 22:02:56 +0000
Message-ID: <496885.r3918395626@nixpkgs.nixlore.dev>
In-Reply-To: <496885@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885#pullrequestreview-3918395626
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A test case for this already kindof exists in the [syncthing-many-devices](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/syncthing/many-devices.nix?rgh-link-date=2026-03-05T19%3A49%3A32.000Z) test. You can change the folder ID on line 122 to any string, but the test will fail if it contains a space. The test fails because the folder was not deleted, due to the issue described above. I'm not sure if we need a new test case or can adjust the one that is already there. [@doronbehar](https://github.com/doronbehar) do you have input on how this could/should be handled?

Yes I think it would be a good idea to modify the existing tests to verify this. In fact, I'd do it as follows (instructions for @s1syph0s ): Perform the following steps:

1. Commit: `nixosTests.syncthing-folders: Test IDs with white space`
2. Make sure the test above fails without any further change
3. Commit: `nixosTests.syncthing-many-devices: Test also IDs with white spaces`
4. Make sure the test above fails without any further change
5. Commit: `nixos/syncthing: fix ignorePatterns with folders with white-space in ID` and write below the commit title that it should fix `nixosTests.syncthing-many-devices`.
6. Make sure `nixosTests.syncthing-folders` passes now.
7. Commit: `nixos/syncthing: fix folder & device deletion override if IDs contain white-spaces
8. Make sure `nixosTests.syncthing-many-devices` passes now.
