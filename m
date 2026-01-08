From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk3: Any gtk3 built program is glitchy
Date: Thu, 08 Jan 2026 02:52:47 +0000
Message-ID: <476995.c3721664566@nixpkgs.nixlore.dev>
In-Reply-To: <476995@nixpkgs.nixlore.dev>
References: <476995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476995#issuecomment-3721664566
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep that's the issue, thank you once again. For anyone who may be reading this, here's my temporary solution until nvidia fixes the bug:

Pin nvidia-open to 580.95.05:
```nix
package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
  version = "580.95.05";
  sha256_64bit = "sha256-hJ7w746EK5gGss3p8RwTA9VPGpp2lGfk5dlhsv4Rgqc=";
  openSha256 = "sha256-RFwDGQOi9jVngVONCOB5m/IYKZIeGEle7h0+0yGnBEI=";
  settingsSha256 = "sha256-F2wmUEaRrpR1Vz0TQSwVK4Fv13f3J9NJLtBe4UP2f14=";
  usePersistenced = false;
};
```
and apply this patch if necessary https://github.com/NixOS/nixpkgs/issues/467145#issuecomment-3603995380
