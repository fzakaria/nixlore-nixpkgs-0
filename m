From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Wed, 03 Sep 2025 15:00:21 +0000
Message-ID: <439700.c3249624385@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3249624385
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbisi thanks for the review! 

I don't think the grub PR necessarily needs to land prior to this PR. The two implementations of using grub are and have always been entirely separate. I believe @ElvishJerricco might be doing some work to move ISOs for the ESP eltorito stuff to using systemd-boot, while reusing the code in the systemd-boot module (which already supports devicetree), but that probably requires some restructuring of how the boot loader install scripts work as a whole. 

As for the common nixos option, there are other examples of generic nixos options that aren't supported by all boot loader install programs. The prime example I can think of is the extlinux boot loader install scripts not supporting specialisations. While I think it is nice if every bootloader install program had the same feature set for shared options, we already haven't been following that. I think what would make the most sense here is to change the grub option to assert that this new option presented in this PR is set to false, since it is not yet capable of using it. Interesting to see what your thoughts are.
