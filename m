From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: ghunt
Date: Sat, 11 Apr 2026 22:13:54 +0000
Message-ID: <509059.c4230272758@nixpkgs.nixlore.dev>
In-Reply-To: <509059@nixpkgs.nixlore.dev>
References: <509059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509059#issuecomment-4230272758
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it makes sense to fix this in nixpkgs, but this should fix for you in the meantime.

```nix
(ghunt.overrideAttrs (
  finalAttrs: prevAttrs: {
    patches = (prevAttrs.patches or [ ]) ++ [
      (pkgs.fetchpatch {
        name = "fix-cover-photo-container-keyerror";
        url = "https://github.com/mxrch/GHunt/commit/5ee893929c51c7a8a665b199bbae04ce85a662b4.patch";
        hash = "sha256-7ugPpeWnzGaD3Ia69TXWC6Hk+1BVAwK5LSXon0ZMvws=";
      })
    ];
  }
))
```
