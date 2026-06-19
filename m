From: "sgsunder" <sgsunder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.arcmenu: 67.2 -> 69.2
Date: Fri, 19 Jun 2026 03:25:03 +0000
Message-ID: <523506.c4748247895@nixpkgs.nixlore.dev>
In-Reply-To: <523506@nixpkgs.nixlore.dev>
References: <523506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523506#issuecomment-4748247895
X-GitHub-Login: sgsunder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm so sorry to not contribute anything productive to this conversation, but is there any way to get the final workflow approved and the new version merged? Should I just learn how to build it myself on NixOS locally at this point?

If you are using flakes it's essentially this:

```nix
    nixpkgs.overlays = [
      ( 
        final: prev: let
          arcmenu = prev.gnomeExtensions.arcmenu.overrideAttrs {
            version = "69.2";
            src = prev.fetchFromGitLab {
              owner = "arcmenu";
              repo = "ArcMenu";
              rev = "v69.2";
              hash = "sha256-BdvFeoXwGxFlBH1JqcSDAKMzN+wBEmZdsz+gXWxQF6Y=";
            };
          };
        in {
          gnomeExtensions = prev.gnomeExtensions // {inherit arcmenu;};
        }
      )
    ];
```
