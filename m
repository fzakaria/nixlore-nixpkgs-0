From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcpdump: init at 0.37.0
Date: Mon, 17 Nov 2025 21:48:31 +0000
Message-ID: <437003.c3543978529@nixpkgs.nixlore.dev>
In-Reply-To: <437003@nixpkgs.nixlore.dev>
References: <437003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437003#issuecomment-3543978529
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for merging, @Aleksanaa, and for the great reviewing
> 
> @dvaerum, if you find that `armhf` is still broken, I'll be happy to work with you on a follow-up PR to fix that

No need, I have confirmed that it works on `x86_64-linux` now that I am finally home again. I can also confirm that it works on my aarch64 after I recompiled the kernel with

```nix
{
  boot.kernelPatches = [
    { name = "btf-debug-info";
      patch = null;
      structuredExtraConfig = with lib.kernel; {
        DEBUG_INFO_BTF = yes;
      };
    }
  ];
};
```

It now works. Now I don't know if this is a problem with the aarch64 kernels in NixOS not exposing/enabling `DEBUG_INFO_BTF` or if it is just because I am using the kernel from
https://github.com/nix-community/nixos-apple-silicon
but the point is that it has nothing to do with the way the package is built, from what I have found.
