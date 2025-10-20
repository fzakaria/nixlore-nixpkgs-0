From: "GardenerAether" <GardenerAether@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meson sanity check permission errors preventing packages from building
Date: Mon, 20 Oct 2025 15:52:47 +0000
Message-ID: <453895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453895
X-GitHub-Login: GardenerAether
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize if this is in an inconvenient format. This is my first nixpkgs issue and I wasn't sure how to categorize it. I also do not currently have a working desktop environment as a result of the issue, so I will attempt to provide as much information as I can through my phone.

Attempting to update my system right now gives me `ERROR: Could not invoke sanity check executable: [Errno 13] Permission denied: '/build/source/build/meson-private/sanitycheckc.exe` on attempts to build `waybar` and `xwayland`, and possibly other packages that I have not been able to reach past that point.

I'm on Linux 6.16.8-asahi, NixOS 25.11.20251015.554961d. I had originally made a separate issue on the nixos-apple-silicon page which seems related but something they are unable to help with, and which does not seem reproducible on their end.

I currently suspect this has something to do with a broken `/tmp` , however I am unable to repair it with any changes. I have tried adding and removing execute permissions, changing the permission mode between `755` `777` as well as the default `1777`, enabling and disabling `boot.tmp.useTmpfs`, declaratively creating an explicit filesystem for `/tmp` with the `exec` option enabled. However nothing seems to be able to resolve the issue I'm having even though all information I could find indicated that this issue was to do with how `/tmp` was mounted.

I'm admittedly at a loss regarding what to do at this point, so I'm hoping that in posting this I'm able to get more information on what the problem actually is.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/453895
