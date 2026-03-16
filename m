From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnetCorePackages.sdk_10_0: Hydra build fails on aarch64-darwin (disk space exhaustion)
Date: Mon, 16 Mar 2026 17:34:59 +0000
Message-ID: <500454.c4069437263@nixpkgs.nixlore.dev>
In-Reply-To: <500454@nixpkgs.nixlore.dev>
References: <500454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500454#issuecomment-4069437263
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure it wont hit the limits of the disks again? I am not to be honest.

I'm honestly not sure what guarantees we have about free disk space on builders, but the VMR build does print disk space periodically, and one of the first ones in the failed build is:

```
  DirSize Before Building source-build-reference-packages
  Filesystem      Size  Used Avail Use% Mounted on
  /dev/disk3s7    229G  219G   10G  96% /nix
```

The last good build has:

```
  DirSize Before Building source-build-reference-packages
  Filesystem      Size  Used Avail Use% Mounted on
  /dev/disk3s7    229G  195G   34G  86% /nix
```
