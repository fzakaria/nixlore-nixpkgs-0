From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: latest generation not set as default boot option when built with profile name
Date: Sun, 05 Apr 2026 19:16:58 +0000
Message-ID: <443031.c4189384244@nixpkgs.nixlore.dev>
In-Reply-To: <443031@nixpkgs.nixlore.dev>
References: <443031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443031#issuecomment-4189384244
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I was taking a look at fixing this but it seems non trivial, since the bootloader install script doesn't get passed the profile name of the current generation, only it's path.

I can think of some solutions:
- Replicate what grub does, by adding an entry at the top that's just called `NixOS` that points to the current generation, then set that entry as the default:
This would be easier to implement but it'll add a duplicate entry
- Look though all profiles in `/nix/var/nix/profiles/` to see which which one matches the current one, then set the default entry to that one:
This one is how I would expect it to work, but it would be more compliment to implement, and slow from the extra io
