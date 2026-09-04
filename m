From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: fix darwin build
Date: Fri, 04 Sep 2026 16:29:19 +0000
Message-ID: <559936.c5543502466@nixpkgs.nixlore.dev>
In-Reply-To: <559936@nixpkgs.nixlore.dev>
References: <559936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559936#issuecomment-5543502466
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://github.com/NixOS/nixpkgs/issues/429216#issuecomment-3138410600:

> Based on the cannot link against a main executable message and the fact that the cemu-ti package uses wrapQtAppsHook, my guess is that it's the same problem https://github.com/NixOS/nixpkgs/pull/396295 was running into: wrapQtAppsHook is misidentifying libraries inside the .app as executables

and some hacky thing I found in

https://github.com/NixOS/nixpkgs/blob/6e2d3fe12f15d592ebd45e721f65831232838b2e/pkgs/by-name/ho/hobbits/package.nix#L57-L59

it seems just marking the dylibs as non-executable fixes the issue. App appears to run fine and open images

https://github.com/user-attachments/assets/c120f66d-47ab-42c4-9ec0-4eb4b3c7b1ab

even HEIC images open fine, so maybe kimageformats isn't needed on darwin.

https://github.com/user-attachments/assets/e57ae45a-e1fc-4e30-8260-74473b504226
