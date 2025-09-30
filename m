From: "bluelinden" <bluelinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.13 -> 1.3.15.3
Date: Tue, 30 Sep 2025 22:27:22 +0000
Message-ID: <445859.c3353993042@nixpkgs.nixlore.dev>
In-Reply-To: <445859@nixpkgs.nixlore.dev>
References: <445859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445859#issuecomment-3353993042
X-GitHub-Login: bluelinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@koffydrop i figured it out, it's because the `fetchgit` option `fetchSubmodules` is true by default - when `skia-aseprite` clones angle2 from `deps.nix`, it tries to clone a google internal repo because that repo's gitattributes isn't meant to be parsed by git, but instead `gn`, which will ignore the internal repo.  `angle2`'s `.gitmodules` needs to be patched to remove [L77-L80](https://github.com/google/angle/blob/a38f60eaa3375140dec6640f10408bdfe1dc2ebd/.gitmodules#L77-L80) to allow the `fetchgit` call to work at build time.
