From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cage: fails to start mythtv
Date: Mon, 08 Dec 2025 01:18:23 +0000
Message-ID: <468366.c3624060567@nixpkgs.nixlore.dev>
In-Reply-To: <468366@nixpkgs.nixlore.dev>
References: <468366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468366#issuecomment-3624060567
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting slightly different results each time.

chatgpt suggested enabling core dumps, so I blindly copied the following config:

```nix
systemd.coredump = {
  enable = true;
  # optional: limit size on disk, or remove to allow large cores
  # maxUse = "2G";
};

boot.kernel.sysctl = {
  "kernel.core_pattern" = "|/run/current-system/systemd/lib/systemd/systemd-coredump %P %u %g %s %t %c %h";
};

systemd.user.services.cage-tty1.serviceConfig = {
  LimitCORE = "infinity";
};
```

Not sure if all of this is required, but it seemed to work. I think a reboot was required. After that I got core dumps from cage, XWayland, and sometimes mythtv:

```
[root@minithink:~]# coredumpctl  | tail -7
Sun 2025-12-07 08:31:38 AEDT    1875 1003 992 SIGABRT present  /nix/store/0kpl1d934jslb4rkiph94cn8kbb24ryl-cage-0.2.1/bin/.cage-wrapped          494.8K
Sun 2025-12-07 08:31:38 AEDT    1991 1003 992 SIGABRT present  /nix/store/r79mzknj3bx5id6x2mrsm4cd9w2w4ikb-xwayland-24.1.9/bin/Xwayland            1.3M
Sun 2025-12-07 08:32:53 AEDT    2520 1003 992 SIGABRT present  /nix/store/0kpl1d934jslb4rkiph94cn8kbb24ryl-cage-0.2.1/bin/.cage-wrapped          495.2K
Sun 2025-12-07 08:32:53 AEDT    2564 1003 992 SIGABRT present  /nix/store/r79mzknj3bx5id6x2mrsm4cd9w2w4ikb-xwayland-24.1.9/bin/Xwayland            1.3M
Sun 2025-12-07 08:35:11 AEDT    3113 1003 992 SIGABRT present  /nix/store/0kpl1d934jslb4rkiph94cn8kbb24ryl-cage-0.2.1/bin/.cage-wrapped          493.6K
Sun 2025-12-07 08:35:11 AEDT    3157 1003 992 SIGABRT present  /nix/store/r79mzknj3bx5id6x2mrsm4cd9w2w4ikb-xwayland-24.1.9/bin/Xwayland            1.3M
Sun 2025-12-07 08:35:16 AEDT    3155 1003 992 SIGSEGV present  /nix/store/9y5pa5hlacil1d3l6w50w5yg8x6kg6s8-mythtv-35.0/bin/.mythfrontend-wrapped   9.3M
```

I gather from this sometimes it was failing before starting mythfrontend, other times it was failing after starting mythfrontend.

Have the stack traces, these didn't help me much.

On a completely different system - Rpi4 running my rust code, initially it didn't work. Then I realized my rust program was still compiled using nixos 25.05 not nixos 25.11. After updating, it started working.

Not the case here with mythtv, everything on 25.11.

chatgpt had some theories, I don't trust it:

> This is a known bad interaction between:
>
> Cage 0.2.x
> 
> wlroots from NixOS 25.11
> 
> Xwayland 24.1.x
>
> MythTV is only triggering the path that causes Xwayland to abort.
