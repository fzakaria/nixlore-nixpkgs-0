From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/guix: enabling guix module causes error on rebuild
Date: Tue, 24 Mar 2026 10:50:20 +0000
Message-ID: <502785.c4117218384@nixpkgs.nixlore.dev>
In-Reply-To: <502785@nixpkgs.nixlore.dev>
References: <502785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502785#issuecomment-4117218384
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error happens in the caller instead of callee. [`static` argument was removed from unstable a month ago.](https://github.com/NixOS/nixpkgs/commit/b56433bafc08895de2f9761b271cf108d8fb4e14) Do you have anything that could be overriding `zlib`? Checked `pkgs/guix`, `pkgs/guile-zlib` package and `modules/guix`, they never touched `zlib`. Code searched nixpkgs for `zlib.override` does not turn up anything of interest.
