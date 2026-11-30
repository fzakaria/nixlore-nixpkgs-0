From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gcc checksum fixes
Date: Mon, 30 Nov 2026 05:48:34 +0000
Message-ID: <553534.c7270024185@nixpkgs.nixlore.dev>
In-Reply-To: <553534@nixpkgs.nixlore.dev>
References: <553534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553534#issuecomment-7270024185
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sempiternal-aurora I think your concerns are incorrect.

`nix-build --no-out-link --no-substitute -A pkgs.pkgsCross.aarch64-multiplatform.gcc` in this branch built successfully, and the change to the shebang in `postInstallSaveChecksumPhase` is rewriting a command in the build system that is run by `make` but the script itself doesn't go into the output. I also cross-built `hello` and ran it through `binfmt_misc`+`qemu`, but it is an `aarch64` binary.
