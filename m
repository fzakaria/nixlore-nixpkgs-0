From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad-wayland: FreeCAD starts, but no 3D rendering (e.g. the part view remains blank white)
Date: Wed, 07 Jan 2026 21:16:05 +0000
Message-ID: <468456.c3720848169@nixpkgs.nixlore.dev>
In-Reply-To: <468456@nixpkgs.nixlore.dev>
References: <468456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468456#issuecomment-3720848169
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly, I happen to be at exactly `89dbf01df72eb5ebe3b24a86334b12c27d68016a` and I still have this bug, so I don't think that this is solved. I cannot re-open this bug, however - should I open a new one @srounce ?

I can narrow down the occurrence a bit more. It is not working as of `89dbf01df72eb5ebe3b24a86334b12c27d68016a`. It was working as of `d9bc5c7dceb30d8d6fafa10aeb6aa8a48c218454`, which I got via the 25.11 branch. However, if I directly run freecad-wayland from d9bc5c, it still has the same issue, so it seems like it must be outside FreeCAD itself.

I have one other app that requires using this same workaround, which is BambuSlicer. I believe that this is from upstream OrcaSlicer and will be fixed by https://github.com/OrcaSlicer/OrcaSlicer/pull/11518, which moves the project from GLFW 3.3.7 to GLFW 3.4. The GLFW project says that 3.3.9 is when GLFW became "fully usable on Wayland, although there are still some issues left to resolve", so it's unsurprising that it does not work well on Wayland with GLFW 3.3.7. I don't see any direct dependencies between FreeCAD and GLFW, however, so this must have a different cause.

https://github.com/dyfrgi/dotfiles/blob/nolazyvim/modules/nvidia.nix here's my nvidia config, and here's the config for the broken host https://github.com/dyfrgi/dotfiles/blob/nolazyvim/hosts/snail-configuration.nix. I am running Niri. My GPU is an NVidia 5080, CPU is AMD 9950X3D. Current kernel is 6.18, but the kernel when it was working normally was 6.12.

Anyway, I can use this workaround as many others seem to have, but I shouldn't have to use a workaround to make it usable so it's definitely a bug.
