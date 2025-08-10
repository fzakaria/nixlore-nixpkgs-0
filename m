From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.86.2 -> 1.86.4
Date: Sun, 10 Aug 2025 22:23:54 +0000
Message-ID: <432170.c3172932767@nixpkgs.nixlore.dev>
In-Reply-To: <432170@nixpkgs.nixlore.dev>
References: <432170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432170#issuecomment-3172932767
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build on aarch64-linux for me:

```
--- FAIL: TestXDP (0.04s)
    xdp_linux_test.go:964: error constructing STUN server: error loading XDP program: field XdpProgFunc: program xdp_prog_func: map counters_map: map create: open /sys/devices/system/cpu/possible: no such file or directory
FAIL
FAIL    tailscale.com/derp/xdp  0.043s
```

It looks like the tests are trying to inspect things with the kernel of the builder it shouldn't?
