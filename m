From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virglrenderer: venus/vulkan is broken
Date: Mon, 01 Jun 2026 17:49:26 +0000
Message-ID: <526801.c4595097689@nixpkgs.nixlore.dev>
In-Reply-To: <526801@nixpkgs.nixlore.dev>
References: <526801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526801#issuecomment-4595097689
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixed it for me:

```nix
    nixpkgs.overlays = [
      (final: prev: {
        virglrenderer = prev.virglrenderer.overrideAttrs (old: {
          mesonFlags = old.mesonFlags ++ [ (prev.lib.mesonBool "vulkan-dload" false) ];
        });
      })
    ];
```
