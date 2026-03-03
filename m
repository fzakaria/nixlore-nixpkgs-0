From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: Failed to install bootloader
Date: Tue, 03 Mar 2026 15:34:58 +0000
Message-ID: <493017.c3991849359@nixpkgs.nixlore.dev>
In-Reply-To: <493017@nixpkgs.nixlore.dev>
References: <493017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493017#issuecomment-3991849359
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be quite good to know which device is out of space. Due to working with efi variables, i am guessing the efi nvram is out of space, i which case we cannot help you.

I recommend running `df`, if anything shows 100% in the `Use%` column, that is likely the cause.
If the causing device has `efivarfs` as the filesystem, your out of space in the efivars.
If the device is one of the partitions of the installation (`/`, `/nix`, `/home`, etc.), i recommend freeing some space and trying again.

Either way this in not a bug in the limine module, i can't help you more than this as i never ran out of space in my efivars before.
Installing limine as removable could be an option, but that might be annoying to use when dual-booting.
