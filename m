From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: remove libgpod dependency/feature
Date: Sat, 24 Jan 2026 10:19:15 +0000
Message-ID: <426403.c3794414874@nixpkgs.nixlore.dev>
In-Reply-To: <426403@nixpkgs.nixlore.dev>
References: <426403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426403#issuecomment-3794414874
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone (like me) still using "hardware many years out of sale/warranty", NixOS is just great:
```nix
    packages =
      let
        strawberryPatched = pkgs.strawberry.overrideAttrs (finalAttrs: previousAttrs: {
          # revert https://github.com/NixOS/nixpkgs/commit/652ce1f95b1142108814536dfee721b949cec4f9
          buildInputs = [
            pkgs.libgpod
          ] ++ previousAttrs.buildInputs;
          cmakeFlags = lib.lists.remove (lib.cmakeBool "ENABLE_GPOD" false) previousAttrs.cmakeFlags;

        });
      in
      [
        strawberryPatched
        ...
      ];
```

(Note: I totally understand the reasons for this PR and I don't think it should be reverted. I just wanted to propose a workaround for anyone impacted :)
