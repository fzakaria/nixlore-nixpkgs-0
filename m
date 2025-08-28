From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildArmTrustedFirmware: use lib.extendMkDerivation
Date: Thu, 28 Aug 2025 09:11:26 +0000
Message-ID: <437813.r3163898769@nixpkgs.nixlore.dev>
In-Reply-To: <437813@nixpkgs.nixlore.dev>
References: <437813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437813#pullrequestreview-3163898769
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but I see that this PR does affect the eval of `armTrustedFirmware` (perhaps others as well). Is that expected?

## Before:

```console
$ git checkout a88ed001fb0c
$ nix eval .#armTrustedFirmwareTools
«derivation /nix/store/bwm64z9yhlwmld676mr0vdv9f4mss0hy-arm-trusted-firmware-2.13.0.drv»
```

## After:

```console
$ git checkout 91c6331190207e815ed83e3890db52e4fc788a1e
$ nix eval .#armTrustedFirmwareTools
«derivation /nix/store/pkrpqpa88b1rgv2661rnhki2bjj0m8g4-arm-trusted-firmware-2.13.0.drv»
```
