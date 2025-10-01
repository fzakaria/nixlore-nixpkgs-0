From: "cmdorexe" <cmdorexe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: far2l - pkgs/by-name/fa/far2l/package.nix droping p7zip and migration to _7zz
Date: Wed, 01 Oct 2025 15:09:42 +0000
Message-ID: <447724.c3356895476@nixpkgs.nixlore.dev>
In-Reply-To: <447724@nixpkgs.nixlore.dev>
References: <447724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447724#issuecomment-3356895476
X-GitHub-Login: cmdorexe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overlays solution be broken: [far2lOverlays.nix](https://github.com/elfmz/far2l/blob/master/far2lOverlays.nix)
7z.so is being removed from the main p7zip package. However, for far2l we specifically need the 7z.so library as a shared library.
We should create a separate package that provides 7z.so, since several packages depends on it.
The solution would be to create a dedicated package lib7z that provides just the 7z.so library.
