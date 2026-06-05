From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] kdePackages: various: split `doc` and `man` outputs (from `out`) for some applicable packages
Date: Fri, 05 Jun 2026 22:07:16 +0000
Message-ID: <528199.c4635944965@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199#issuecomment-4635944965
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the closure size impact on the graphical ISO?

Presumably, either small shrinking or nothing at all. Depends on whether the nixos in the image keeps `doc` outputs for `environmentPackages` (I think this is controlled by some option like `system.documentation` or smth).

These changes should not add new files to any closure. They simply do what is essentially `mv $out/share/doc $doc/share/doc` on a bunch of packages.

__

I will try to give building an image a chance, but rebuilding so much KDE stuff will take quite a while on my machine (Ryzen 5 4600H with 12 threads).
