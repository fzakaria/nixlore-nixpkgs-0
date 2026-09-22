From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Tue, 22 Sep 2026 03:49:52 +0000
Message-ID: <565635.rc4068300727@nixpkgs.nixlore.dev>
In-Reply-To: <565635.rc4067675388@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.rc4067675388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4068300727
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix

Changing this breaks the `installPhase` of `pkgsCross.musl64.go`, the new check covers it while the old system strings were equivalent... just going to revert for now.
