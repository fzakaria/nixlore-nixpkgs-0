From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/util-linux: add tests
Date: Mon, 12 Jan 2026 13:35:19 +0000
Message-ID: <470137.rc2682304498@nixpkgs.nixlore.dev>
In-Reply-To: <470137.rc2614275543@nixpkgs.nixlore.dev>
References: <470137@nixpkgs.nixlore.dev> <470137.rc2614275543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470137#discussion_r2682304498
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/util-linux.nix b/nixos/tests/util-linux.nix
> @@ -0,0 +1,105 @@
> [...]
> +    {
> +      networking.useDHCP = false;
> +
> +      networking.interfaces = lib.mkForce { };
> +
> +      environment.systemPackages = [
> +        (pkgs.writeShellScriptBin "util-linux-test" ''
> +          source ${util-linux-with-check.inputDerivation}

Ok, so I got back to this.

I tried just running the test suite inside the sandbox.

The test suite actually skips all the tests which need root automatically, which is quite a lot of tests. And also there are these failures:

```
  16 tests of 302 FAILED

      fadvise/drop
      findmnt/df-options
      lsblk/lsblk
      lsfd/column-ainodeclass
      lsfd/column-type
      lsfd/mkfds-netlink-protocol
      lsfd/mkfds-socketpair
      lsfd/mkfds-tcp
      lsfd/mkfds-tcp6
      lsfd/mkfds-udp
      lsfd/mkfds-udp6
      lsfd/mkfds-unix-dgram
      lsfd/mkfds-unix-stream
      lsfd/mkfds-unix-stream-requiring-sockdiag
      lsfd/option-inet
      schedutils/coresched
```

---

`util-linux` is fundamentally a tool for interacting with the kernel. Our sandbox is designed to limit the interactions with the kernel to a minimum necessary for building software. I think in order to earnestly test `util-linux` functionality we need to give it direct access to the kernel it needs to interact with, and a VM is the closest we can get. If you find this particularly ugly, I can try getting it to work with the other solution of `runInLinuxVM`.
