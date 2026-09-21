From: "dodomorandi" <dodomorandi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix php-gd function detection in cross-compilation
Date: Mon, 21 Sep 2026 16:37:21 +0000
Message-ID: <516877.c5764029582@nixpkgs.nixlore.dev>
In-Reply-To: <516877@nixpkgs.nixlore.dev>
References: <516877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516877#issuecomment-5764029582
X-GitHub-Login: dodomorandi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks for the patch. would an update to the gd library itself fix the issue? the latest stable version is ages old but recent upstream commits switched to cmake which would improve cross compilation support in gd itself

For what I can see, included the linked issue in the PHP repo, the problem is not related at all to the GD library, but how the PHP build system tries to detect its presence. I highly doubt that changing how the `libgd` is build could change its detection from the PHP project. Moreover, PHP still rely on autotools, which would also make any possible CMake integration of libgd pretty useless.
