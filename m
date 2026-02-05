From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdotool
Date: Thu, 05 Feb 2026 14:51:33 +0000
Message-ID: <484350.c3854165084@nixpkgs.nixlore.dev>
In-Reply-To: <484350@nixpkgs.nixlore.dev>
References: <484350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484350#issuecomment-3854165084
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'm using now (latest version with a commit that fixed it):
```nix
      (
        kdotool.overrideAttrs (finalAttrs: previousAttrs: {
          version = "master";
          src = fetchFromGitHub {
            owner = "jinliu";
            repo = "kdotool";
            rev = "1ad61acb56c0707df53a4d9ce10153a87f08523b";
            hash = "sha256-zGuq8YjxLRSd26UfRgBfKveesZy6ruVLQlTbGN/afoE=";
          };
          cargoDeps = rustPlatform.fetchCargoVendor {
            inherit (finalAttrs) src;
            hash = "sha256-CZr/aPAPFjeJdlF8wvf1c16bBGhzGhVW3WnZJ8TC68A=";
          };
        })
      )
```
