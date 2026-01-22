From: "JyJyJcr" <JyJyJcr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: incorrect ABI on aarch64-darwin
Date: Thu, 22 Jan 2026 06:19:21 +0000
Message-ID: <481285.c3782689270@nixpkgs.nixlore.dev>
In-Reply-To: <481285@nixpkgs.nixlore.dev>
References: <481285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481285#issuecomment-3782689270
X-GitHub-Login: JyJyJcr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A preferable approach would be to append the Darwin kernel version internally: extract `stdenv.<flag>Platform.darwinMinVersion`, convert it to the corresponding Darwin kernel version, and then append it to the  `--<kind>` argument when the argument is passed to `config.sub`.
https://github.com/JyJyJcr/nix-gcc-aarch64-darwin-test/blob/d395906ba514819d82f2674009833d7ff2ad0c50/flake.nix#L13-L47
This avoids hard-coding the kernel version, and also expected to work with old version darwin `stdenv`.
