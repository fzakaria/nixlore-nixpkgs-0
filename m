From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Tue, 22 Sep 2026 00:54:35 +0000
Message-ID: <565635.rc4067650104@nixpkgs.nixlore.dev>
In-Reply-To: <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4067650104
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix

[minor] this seems out of place now. i can't see anything that would need a c compiler to provide something here (other than the old `CXX_FOR_TARGET`, but even that used an explicit path). we've traced the addition of this back to f4033eeeafc0c180a45c9e17b9577e6ce2c93681, but with the explicit compiler paths provided in `CC_FOR_TARGET`/`CXX_FOR_TARGET`, we think this can be removed?
