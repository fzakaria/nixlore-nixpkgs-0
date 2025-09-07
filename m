From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irqbalance: 1.9.4 -> 1.9.4-unstable-2025-06-10
Date: Sun, 07 Sep 2025 11:02:26 +0000
Message-ID: <439411.c3263692424@nixpkgs.nixlore.dev>
In-Reply-To: <439411@nixpkgs.nixlore.dev>
References: <439411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439411#issuecomment-3263692424
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to look closer at this and try to write a nixos test for it.

I'm still getting errors when the daemon tries to change IRQ affinity, although not with the exact same message.

```
machine # [   15.004029] irqbalance[658]: Cannot change IRQ 31 affinity: Permission denied
machine # [   15.005303] irqbalance[658]: IRQ 31 affinity is now unmanaged
machine # [   15.006154] irqbalance[658]: Cannot change IRQ 32 affinity: Permission denied
machine # [   15.007040] irqbalance[658]: IRQ 32 affinity is now unmanaged
```

I'll try to poke at it a bit more and see if I'm able to figure out what's happening, but I thought I'd leave a comment in case you know what's going on. Feel free to hit me up on matrix if you'd like to look at it together :)

Edit: on further inspection, IRQ 31 and 32 turned out to be a virtual block device, the rest of the queues are managed correctly. I think we can ignore this.

Do you mind if I append the nixos test in a new commit here?
