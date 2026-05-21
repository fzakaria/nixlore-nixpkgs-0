From: "josh-sukheja" <josh-sukheja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: picard
Date: Thu, 21 May 2026 09:36:08 +0000
Message-ID: <515736.c4506800973@nixpkgs.nixlore.dev>
In-Reply-To: <515736@nixpkgs.nixlore.dev>
References: <515736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515736#issuecomment-4506800973
X-GitHub-Login: josh-sukheja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Sorry for the delay. I've tested locally:

`master`:
- Running `nix shell github:nixos/nixpkgs/master#picard` works. I can then run `picard` and I get the GUI.
- Running `nix shell github:nixos/nixpkgs/master#chromaprint` works. There's no chromaprint binary but I get a shell built successfully.

`nixos-unstable`:
- Running `nix shell github:nixos/nixpkgs/nixos-unstable#picard` does not work. It fails because the `chromaprint` tests crash, which you fixed on staging in https://github.com/NixOS/nixpkgs/pull/515959.
- Running `nix shell github:nixos/nixpkgs/nixos-unstable#chromaprint` does not work for the same reason.

How do we get the chromaprint tests PR into nixos-unstable now?
