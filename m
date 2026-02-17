From: "NicoWeio" <NicoWeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsmartcontrol: fix runtime smartctl lookup
Date: Tue, 17 Feb 2026 21:01:06 +0000
Message-ID: <491101.c3917069141@nixpkgs.nixlore.dev>
In-Reply-To: <491101@nixpkgs.nixlore.dev>
References: <491101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491101#issuecomment-3917069141
X-GitHub-Login: NicoWeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it makes sense for us to support _update-smart-drivedb_ anyway, as it attempts to overwrite `/usr/share/smartmontools/drivedb.h`. This works in Arch, for example, but…
- We'd need to think of some other _writable_ path
- The script modifies a source file from _another_ package (smartmontools)
- This all probably goes against Nix principles

So I'd probably not even include _xterm_ but rather find a way to disable the action / tell the user why it doesn't make sense. We could of course just replace the binary to print the desired notice to xterm, but I don't really want to include a dependency just so it can tell us that it doesn't work.

---
On a side note, `pacman -F /sbin/update-smart-drivedb` or _Find package contents_ in the [Arch package index](https://archlinux.org/packages/extra/x86_64/gsmartcontrol/) don't find the update script. Makes me wonder how it even gets to be there.
