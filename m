From: "ryincler" <ryincler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sunshine
Date: Tue, 24 Feb 2026 19:58:54 +0000
Message-ID: <493758.c3954410597@nixpkgs.nixlore.dev>
In-Reply-To: <493758@nixpkgs.nixlore.dev>
References: <493758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493758#issuecomment-3954410597
X-GitHub-Login: ryincler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is a breakage that comes from the boost update 1.87 -> 1.89. It should probably be tracked on the boost 1.89 update build failure tracker issue [here](https://github.com/NixOS/nixpkgs/issues/485826).

As a workaround for now, you can override the package to use boost187 instead to get it to build.
```nix
services.sunshine.package = pkgs.sunshine.override {
  boost = pkgs.boost187;
};
```
