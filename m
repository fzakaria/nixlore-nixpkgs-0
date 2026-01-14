From: "johanbrk" <johanbrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: j
Date: Wed, 14 Jan 2026 03:21:40 +0000
Message-ID: <479840.c3747503791@nixpkgs.nixlore.dev>
In-Reply-To: <479840@nixpkgs.nixlore.dev>
References: <479840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479840#issuecomment-3747503791
X-GitHub-Login: johanbrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, since neither `NIX_CFLAGS_COMPILE` nor `NIX_CPPFLAGS_COMPILE` are defined in the package definition, the override can be simplified to:
```nix
(pkgs.j.overrideAttrs (oldAttrs: {
  NIX_CFLAGS_COMPILE = " -std=gnu17 -Wno-error";
  NIX_CPPFLAGS_COMPILE = " -include stdint.h";
}))
