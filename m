From: "zehata" <zehata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo-dock: init at 3.6.2
Date: Sat, 14 Nov 2026 12:07:34 +0000
Message-ID: <499438.c6877030805@nixpkgs.nixlore.dev>
In-Reply-To: <499438@nixpkgs.nixlore.dev>
References: <499438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499438#issuecomment-6877030805
X-GitHub-Login: zehata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using cairo-dock on nixos 26.05 using `package.nix` as `derivation.nix` from this PR. I just had to replace `extra-cmake-modules` with `kdePackages.extra-cmake-modules` and create a boilerplate `default.nix`, and I can build with `nix-build` to install it.

This is slightly tangential, but I had some issues with applications not launching when I click the launcher. I trial-and-errored a bit with the flags and found that it only works when using the flag `--disable-systemd` (and `--force-gio-launch`, since that adds this flag as well). I haven't had time to investigate the cause though. Hopefully this might serve as a clue for investigation, or that this might help other people with the same issue.
