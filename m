From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rocmPackages: 7.2.3 -> 7.2.4
Date: Sun, 11 Oct 2026 11:30:27 +0000
Message-ID: <572764.c6108557063@nixpkgs.nixlore.dev>
In-Reply-To: <572764@nixpkgs.nixlore.dev>
References: <572764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572764#issuecomment-6108557063
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicating testing from https://github.com/NixOS/nixpkgs/pull/506820 using the shell below produces similar results on master vs the update branch for the test program.
```nix
{
  pkgs ? import ./nixpkgs { },
  #pkgs ? import <nixpkgs> { },
}:

pkgs.mkShell {
  buildInputs = with pkgs; [
    rocmPackages.llvm.clang
    rocmPackages.rocprofiler-sdk
    rocmPackages.clr
  ];
}
```
