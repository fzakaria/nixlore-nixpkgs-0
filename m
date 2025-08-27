From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Wed, 27 Aug 2025 03:51:52 +0000
Message-ID: <435753.c3226649141@nixpkgs.nixlore.dev>
In-Reply-To: <435753@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#issuecomment-3226649141
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I generally agree with all the drawbacks that @emilazy mentioned. I do think it's trouble to support nonstandard boot protocols, the `/dev/mem` scan is silly, and any implication that we endorse Ventoy is problematic. However.

> We’ve never signalled any official support for Ventoy and it’s well‐known that it often breaks the NixOS ISO.

This *isn't* well known. Known by those of us who deal with the ISO a lot, sure. But even among NixOS contributors, I don't think it's well known that Ventoy's normal operating mode is a terrible hack that often doesn't work with NixOS. And people often assume the problem is NixOS, not Ventoy.

I also think the maintenance cost of this in the future will be very close to zero. I don't anticipate this protocol changing at all. As soon as this implementation gets in the way of any forward progress in NixOS, I'll be the first to remove it and replace it with something that informs the user that the ISO is not Ventoy compatible. But I don't see that happening. The only thing that it *might* get in the way of is the distant concept of replacing the BIOS boot loader with a UEFI shim implementation, but even in that case we could simply not support Ventoy+BIOS.

So while I fully agree with *what* the drawbacks of this approach are, I don't think the *magnitude* of those drawbacks is very large at all. Meanwhile, this very popular tool actively causes new users to think that NixOS is broken, which is a problem that to me seems greater in magnitude.
