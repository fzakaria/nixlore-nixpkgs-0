From: "johanbrk" <johanbrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: j
Date: Wed, 14 Jan 2026 03:07:53 +0000
Message-ID: <479840.c3747477868@nixpkgs.nixlore.dev>
In-Reply-To: <479840@nixpkgs.nixlore.dev>
References: <479840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479840#issuecomment-3747477868
X-GitHub-Login: johanbrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some testing I found the override needed to get the package to compile for now:
```nix
(pkgs.j.overrideAttrs (oldAttrs: {
  NIX_CFLAGS_COMPILE = (oldAttrs.NIX_CFLAGS_COMPILE or "") + " -std=gnu17" + " -Wno-error";
  NIX_CPPFLAGS_COMPILE = (oldAttrs.NIX_CPPFLAGS_COMPILE or "") + " -include stdint.h";
}))
