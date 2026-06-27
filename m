From: "zweiler1" <zweiler1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Sat, 27 Jun 2026 19:57:59 +0000
Message-ID: <530494.c4820972862@nixpkgs.nixlore.dev>
In-Reply-To: <530494@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#issuecomment-4820972862
X-GitHub-Login: zweiler1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really tried to use your suggested approach of changing the flags of LLVM. I needed to change the `build.zig` several times to support various things to make it work. In the end, it does not work since i want and need LLVM to be built statically, so i need the `.a` libraries available to me, and it got to the point where I was adding almost as many flags to the `devExtraCmakeFlags` as i had in my `build.zig` file to begin with.

So, as far as I am concerned, it is better to let the build script build LLVM. I do not mind it being "separately maintained" (building LLVM myself) since
1. I am doing this since over a year now already and
2. I need to build LLVM manually for Windows anyways (mingw) and for other platforms too, so I wouldn't gain anything from doing it "the nix way".

My main platform is Arch Linux, but I used NixOS for a few years in the past (just doesn't work as flawless on my Laptop hardware configuration). I still use the nix package manager on Arch though, as I think it's just a wonderful piece of tech, so that's why i wanted to publish my language to Nix as well. It's already published on winget, the AUR and COPR. So... as far as I can tell, the need to build LLVM myself is staying...

[Edit]: I wanted to ask you something else... how do i squash all changes to 3 separate commits (added maintainer, added flintc, added fip-c)? I used git + github for quite a while now but I mostly build stuff on My own, so there is no need for merging or doing stuff like this.
