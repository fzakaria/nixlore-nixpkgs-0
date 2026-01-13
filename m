From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: add `patchelf` to `nativeBuildInputs`
Date: Tue, 13 Jan 2026 22:34:16 +0000
Message-ID: <479830.c3746873110@nixpkgs.nixlore.dev>
In-Reply-To: <479830@nixpkgs.nixlore.dev>
References: <479830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479830#issuecomment-3746873110
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested on Linux - the build succeeds without the explicit patchelf since stdenv already provides it.

Are you building on Darwin? If so, the warning likely comes from something trying to process the bundled Linux ELF binaries (sharp-linux-x64, etc.) that are unused on macOS. Adding patchelf would silence the warning but wouldn't fix the underlying issue.

On Linux it shrinks the rpaths of some binaries in node_modules, which is probably good, but the package doesn't need that on Darwin, or if it does, it can't use patchelf for it.

I think this should be solved by making the Nixpkgs binary patching logic for Darwin smarter.
