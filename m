From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux_7_2.ddcci-driver
Date: Mon, 24 Aug 2026 13:28:38 +0000
Message-ID: <554041.c5395898186@nixpkgs.nixlore.dev>
In-Reply-To: <554041@nixpkgs.nixlore.dev>
References: <554041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554041#issuecomment-5395898186
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created my own merge request to the upstream `ddcci-driver-linux`, because I was checking if the implementation is correct.
The implementation for the `db5d6b87b2c85ff91a4470c50a4da99534d9917c` revision should be correct.

However, I was reading through the kernel documentation and saw that the function `sysfs_emit` exists, which simplifies the code: https://gitlab.com/ddcci-driver-linux/ddcci-driver-linux/-/merge_requests/21

Note that the kernel documentation about reading attributes says:

> New implementations of show() methods should only use sysfs_emit() or sysfs_emit_at() when formatting the value to be returned to user space.

See: https://docs.kernel.org/filesystems/sysfs.html#reading-writing-attribute-data from kernel 7.2.0, last revised 16 August 2011.

To use my patch, you may use:

```nix
{ pkgs, ... }: {
  config.boot.kernelPackages = pkgs.linuxPackages_latest.extend (
    _final: prev: {
      ddcci-driver = prev.ddcci-driver.overrideAttrs (oldAttrs: {
        patches = [
          (pkgs.fetchpatch {
            name = "Use-sysfs_emit-and-field-width-specifier.patch";
            url = "https://gitlab.com/liquidnya/ddcci-driver-linux/-/commit/9510aa4aebf32678884f55ae251e54012a354ed1.patch";
            hash = "sha256-s12ers7nPFaHOB+8/S8t3dtdoR6slukkfNPdghgftNs=";
          })
        ] ++ (oldAttrs.patches or []);
      });
    }
  );
}
```

I tested this patch on NixOS 26.05 (revision a9e6d84f9c2f9012f5fe7d964a7851352300e61a), see upstream merge request.
