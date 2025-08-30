From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildArmTrustedFirmware: use lib.extendMkDerivation
Date: Sat, 30 Aug 2025 13:23:00 +0000
Message-ID: <437813.c3239261750@nixpkgs.nixlore.dev>
In-Reply-To: <437813@nixpkgs.nixlore.dev>
References: <437813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437813#issuecomment-3239261750
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nix eval .#armTrustedFirmwareTools
> ```

Appears to be due to the removal of the depsBuildBuild for `armTrustedFirmwareTools` only, which doesn't appear to be needed.

```
$ nix-diff /nix/store/bwm64z9yhlwmld676mr0vdv9f4mss0hy-arm-trusted-firmware-2.13.0.drv /nix/store/pkrpqpa88b1rgv2661rnhki2bjj0m8g4-arm-trusted-firmware-2.13.0.drv
- /nix/store/bwm64z9yhlwmld676mr0vdv9f4mss0hy-arm-trusted-firmware-2.13.0.drv:{out}
+ /nix/store/pkrpqpa88b1rgv2661rnhki2bjj0m8g4-arm-trusted-firmware-2.13.0.drv:{out}
• The set of input derivation names do not match:
    + gcc-wrapper-14.3.0
• The environments do not match:
    - extraMakeFlags=HOSTCC=gcc fiptool certtool
    depsBuildBuild=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0
```
