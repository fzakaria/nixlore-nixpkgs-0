From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl{,_0_2{0,3,7}}, libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch`
Date: Mon, 08 Jun 2026 15:23:05 +0000
Message-ID: <528642.c4650522665@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642#issuecomment-4650522665
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. So if I understand correctly, passing `--with-gcc-arch=generic` or `--with-gcc-arch=unknown` behaves the same, so this PR should be a no-op where `stdenv.hostPlatform.gcc.arch` is not defined.

On platforms where `stdenv.hostPlatform.gcc.arch` is defined, I believe `-march=${stdenv.targetPlatform.gcc.arch}` should be present in `${stdenv.cc}/nix-support/cc-cflags-before`, so that it is used implicitly for most packages. However, we are dealing here with packages that pre-exist before `stdenv`. Do you know if the flag is present when building these packages?
