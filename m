From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multios-usb: init at 0.14.2
Date: Sat, 24 Oct 2026 23:43:03 +0000
Message-ID: <563389.r5640337143@nixpkgs.nixlore.dev>
In-Reply-To: <563389@nixpkgs.nixlore.dev>
References: <563389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563389#pullrequestreview-5640337143
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

can confirm I needed this config to boot a NixOS iso:

```nix
boot.initrd = {
  systemd.enable = false;
  availableKernelModules = [ "exfat" ];
  kernelModules = [ "exfat" ];
  supportedFilesystems = [ "exfat" ];
};
```

Reviewed-by: phlip9 <phlip9@users.noreply.github.com>
