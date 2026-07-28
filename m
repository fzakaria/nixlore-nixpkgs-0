From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nixos-rebuild: share scaffolding between tests
Date: Tue, 28 Jul 2026 17:54:42 +0000
Message-ID: <546769.c5107785701@nixpkgs.nixlore.dev>
In-Reply-To: <546769@nixpkgs.nixlore.dev>
References: <546769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546769#issuecomment-5107785701
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that

```
nixpkgs-review pr 546769 -p nixosTests.nixos-rebuild-install-bootloader -p nixosTests.nixos-rebuild-specialisations -p nixosTests.nixos-rebuild-store-path -p nixosTests.nixos-rebuild-target-host
```

Will appear error (big eval spew) even though it returns exit code 0.

This is due to a bug or deficiency in `nixpkgs-review` which evaluates `-p` arguments with `--no-instantiate`. Any test which includes `system.includeBuildDependencies = true` requires referencing `system.drvPath` -- which obviously requires the .drv to actually exist in the store so Nix can hash the referencing derivation.

Anyway. Checking out the PR locally will allow running the tests, which do in fact evaluate and pass.
