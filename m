From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF (AAVMF): broken on nixos-unstable?
Date: Sat, 02 May 2026 19:03:13 +0000
Message-ID: <485220.c4364516249@nixpkgs.nixlore.dev>
In-Reply-To: <485220@nixpkgs.nixlore.dev>
References: <485220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485220#issuecomment-4364516249
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an interesting discovery just now.

```
- "-machine" "type=virt,gic-version=max"
+ "-machine" "type=virt"
```

and now my qemu machine is booting with newer OVMF firmware. I'm not super familiar with this space. An LLM suggested that maybe gic-version=max was picking a ... version higher than my OVMF supports. But that doesn't make sense, as `gic-version=max` works with the 2024xx firmware.

Maybe there's an OVMF regression specifically around the gic version, or they broke the later version(s) of GIC support? I'm not sure.
