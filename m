From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddns-updater: Fix stuck-in-dns-resolver error
Date: Fri, 15 Aug 2025 21:46:31 +0000
Message-ID: <432758.c3192836741@nixpkgs.nixlore.dev>
In-Reply-To: <432758@nixpkgs.nixlore.dev>
References: <432758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432758#issuecomment-3192836741
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can avoid the wrapper if we configure this through a build tag instead:
```nix
buildGoModule {

...

GOFLAGS = [
  "-tags=netgo"
];

...

}
```
