From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove nix fallback paths
Date: Wed, 17 Dec 2025 23:48:22 +0000
Message-ID: <471439.c3667617839@nixpkgs.nixlore.dev>
In-Reply-To: <471439@nixpkgs.nixlore.dev>
References: <471439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471439#issuecomment-3667617839
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aren't the fallback paths still used by `nix upgrade-nix`?

https://github.com/NixOS/nix/blob/b6add8dcc6f4f6feb1ce83aaffe4d7e660e6f616/src/libstore/include/nix/store/globals.hh#L1358
```
    Setting<std::string> upgradeNixStorePathUrl{
        this,
        "https://github.com/NixOS/nixpkgs/raw/master/nixos/modules/installer/tools/nix-fallback-paths.nix",
        "upgrade-nix-store-path-url",
        R"(
          Used by `nix upgrade-nix`, the URL of the file that contains the
          store paths of the latest Nix release.
        )"};
```
