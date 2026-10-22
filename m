From: "adam-tj" <adam-tj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Thu, 22 Oct 2026 16:35:36 +0000
Message-ID: <575192.c6345963653@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6345963653
X-GitHub-Login: adam-tj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A module such as this is also not working right now

```
{
  services.udev.packages = [ pkgs.dolphin-emu ];
  boot.extraModulePackages = [ config.boot.kernelPackages.gcadapter-oc-kmod ];
  boot.kernelModules = [ "gcadapter_oc" ];
}
```

> cat: extra/gcadapter_oc.ko.cer: No such file or directory
