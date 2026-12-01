From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: resolve modprobe through its store path
Date: Tue, 01 Dec 2026 03:34:04 +0000
Message-ID: <594853.rc4748903222@nixpkgs.nixlore.dev>
In-Reply-To: <594853.rc4745248123@nixpkgs.nixlore.dev>
References: <594853@nixpkgs.nixlore.dev> <594853.rc4745248123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594853#discussion_r4748903222
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/swraid-stage2.nix b/nixos/tests/swraid-stage2.nix

Thanks for this idea. I tried it and it doesn't work as-is because udev rules only do:

```
# Bare disks are ready when add event happens, the raid can be assembled.
ACTION=="change", KERNEL!="dm-*|md*", GOTO="md_inc_end"
```

I'd also say it's better to test with something resembling a real setup. (Though I am not entirely happy about the shape of qemu.drives setting.)
