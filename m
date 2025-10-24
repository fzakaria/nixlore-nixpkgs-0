From: "dcunited001" <dcunited001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fcitx5
Date: Fri, 24 Oct 2025 02:17:45 +0000
Message-ID: <454887.c3440485781@nixpkgs.nixlore.dev>
In-Reply-To: <454887@nixpkgs.nixlore.dev>
References: <454887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454887#issuecomment-3440485781
X-GitHub-Login: dcunited001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anseryde was this fixed? [this patch](https://github.com/fcitx/fcitx5-qt/commit/6ac4fdd8e90ff9c25a5219e15e83740fa38c9c71.patch?full_index=1) mentions `For Qt6, prior Qt 6.10 the private is implicity, 6.10 seems to be explicit and has split cmake target.` and the [commit](https://github.com/NixOS/nixpkgs/commit/b208b07fd09818a1b3308ef197dc4cf869827e8a) does as well.

I think it's building with qtbase 6.10, but idk that the patches applied really compose into a working derivation. i recently upgraded to nixpkgs-unstable, but i checked the service and how I implemented it. idk enough about cmake or how to instantiate the build environment for a nix derivation to check.

i had just run `nixos-rebuild switch` with my flake lock pinned to revision `880095` and the system updated. i tried rolling back, but i can't get the system to build now from the earlier revision. is it possible that my system's Qt environment is leaking into the build? there's a note from some of the Qt 6.10 changes about that.
