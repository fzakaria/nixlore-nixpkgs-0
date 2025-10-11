From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sat, 11 Oct 2025 21:05:11 +0000
Message-ID: <449939.c3393658023@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3393658023
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that eliminates one potential bug. Which means, it's either a change (or bug) in the kernel rendering it incompatible with systemd-boot, or a result of the way nixos is building the package. I only pinned the kernel down to 6.16 in my nixos configuration, sticking with latest systemd. The old kernel boots, the new one doesn't. 

Hard to imagine that we'd be the only users of a current kernel with systemd-boot, so either nobody else noticed it so far or it's a limited issue. And by limited I mean it's limited to nixos users (with systemd-boot) or limited to a specific hardware/system. In this case, we're running on completely different hardware...

It would be great to have at least one report where our combination is running fine with no issues. Otherwise I'm running out of ideas. And I have no real clue how to debug systemd-boot itself. That's way out of my comfort zone... 

(I might be able to build a virtual reproduction of my system, maybe tomorrow. With uefi, systemd-boot and a serial console.)  

Almost forgot: You mentioned you're not running secureboot. Can you share the output of `bootctl status --no-pager`? To limit debugging to common components...
