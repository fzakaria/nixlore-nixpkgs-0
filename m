From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fceux{,-qt5}
Date: Fri, 27 Mar 2026 00:12:46 +0000
Message-ID: <500611.c4139147790@nixpkgs.nixlore.dev>
In-Reply-To: <500611@nixpkgs.nixlore.dev>
References: <500611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500611#issuecomment-4139147790
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those waiting for a temporary fix, the following will do (not the best solution):
```nix
fceux = pkgs.fceux.override {
    minizip = pkgs.minizip-ng.overrideAttrs (prev: {
        cmakeFlags = prev.cmakeFlags ++ [ "-DMZ_LIB_SUFFIX=''" ];
    });
};
```
