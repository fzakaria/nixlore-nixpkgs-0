From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Tue, 03 Nov 2026 12:06:58 +0000
Message-ID: <547296.rc4454421388@nixpkgs.nixlore.dev>
In-Reply-To: <547296.patch.6c4747ca195d@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.patch.6c4747ca195d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r4454421388
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libloot/default.nix b/pkgs/development/python-modules/libloot/default.nix

IIRC, taking `pkgs` as a package argument is a bit of an anti-pattern. Instead, we usually take a custom arg like `libloot-native` and pass it from the callPackage args in python-packages.nix

E.g.
https://github.com/NixOS/nixpkgs/blob/eb44f97fafca0f37668aa38dee571c1d552aa8ec/pkgs/top-level/python-packages.nix#L171-L173

or

https://github.com/NixOS/nixpkgs/blob/eb44f97fafca0f37668aa38dee571c1d552aa8ec/pkgs/top-level/python-packages.nix#L1326-L1328
