From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.git: fix cygwin build
Date: Sat, 24 Jan 2026 18:54:17 +0000
Message-ID: <483426.c3795346725@nixpkgs.nixlore.dev>
In-Reply-To: <483426@nixpkgs.nixlore.dev>
References: <483426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483426#issuecomment-3795346725
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and it's not even used in nix-store

Just to clarify this: It isn't used *directly*, but it is a dependencies of the actual AWS packages that are directly linked against.

https://github.com/NixOS/nixpkgs/blob/88d3861acdd3d2f0e361767018218e51810df8a1/pkgs/by-name/aw/aws-sdk-cpp/package.nix#L94
https://github.com/NixOS/nixpkgs/blob/88d3861acdd3d2f0e361767018218e51810df8a1/pkgs/by-name/aw/aws-crt-cpp/package.nix#L47-L50

…and `lib.meta.availableOn stdenv.*platform package` only handles availability according to `package.meta.platforms` & `package.meta.badPlatforms` - not of `package`'s dependencies.
