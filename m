From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd/iso-image: include memtest86+ in grub menu
Date: Fri, 31 Oct 2025 04:29:09 +0000
Message-ID: <456817.r3402556345@nixpkgs.nixlore.dev>
In-Reply-To: <456817@nixpkgs.nixlore.dev>
References: <456817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456817#pullrequestreview-3402556345
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #451989, though each of these has something the other doesn't. The other one puts the menu entry in `buildMenuGrub2`, which isn't correct because that's used in multiple places. You've got it as a sibling to the firmware setup / shutdown entries, which is better. And you're using `(\$root)`, which matches what we do elsewhere in the config. But the other PR has `--class debug`, which gives it a better icon that I think is a nice improvement.

I'm inclined to say this one has more going for it, but I'd like to see the `--class debug`. @winterqt Maybe you can add that and add `Co-authored-by:` for @PlasmaPower?
