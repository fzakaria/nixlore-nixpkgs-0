From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty{,-bin}: 1.1.3 -> 1.2.0
Date: Mon, 22 Sep 2025 10:24:30 +0000
Message-ID: <443221.c3318087818@nixpkgs.nixlore.dev>
In-Reply-To: <443221@nixpkgs.nixlore.dev>
References: <443221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443221#issuecomment-3318087818
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the exact same error. Haven't tried out any of the patches.

EDIT: I ended up reverting this PR.

```nix
  pkgsUnstable = pkgs.applyPatches {
    src = sources.nixpkgs;
    name = "pkgs-unstable-patched";
    patches = [
      # REVERTY ghostty{,-bin}: 1.1.3 -> 1.2.0
      (pkgs.fetchpatch {
        url = "https://github.com/NixOS/nixpkgs/pull/443221.patch";
        sha256 = "sha256-ZM2HaRfiKZn/tjK6PEUIzWIg5MlBCZNg1L27DED4ZF4=";
        revert = true;
      })
    ];
  };
```
