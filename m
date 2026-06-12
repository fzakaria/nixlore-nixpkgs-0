From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: Crashes and No preview
Date: Fri, 12 Jun 2026 23:44:45 +0000
Message-ID: <513195.c4696579288@nixpkgs.nixlore.dev>
In-Reply-To: <513195@nixpkgs.nixlore.dev>
References: <513195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4696579288
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Orca and bambu studio have always been problematic for me on Wayland+NVIDIA. As for the solution, I think that what @unkn proposes is good enough for now. Updating to 2.4 seems like a no-go for me since bambu printers were removed form Orca (I guess due to Bambu's legal offense).
If someone wants to update to 2.4 then this is the way:
```nix
((pkgs.orca-slicer.override {
  withNvidiaGLWorkaround = true;
  eigen = pkgs.eigen.overrideAttrs (old: rec {
    version = "5.0.1";
    src = pkgs.fetchFromGitLab {
      owner = "libeigen";
      repo = "eigen";
      tag = version;
      hash = "sha256-8TW1MUXt2gWJmu5YbUWhdvzNBiJ/KIVwIRf2XuVZeqo=";
    };
    patches = [ ];
  });
  wxwidgets_3_1 =
    let wx33 = pkgs.wxwidgets_3_3;
    in wx33 // {
      override = _args: wx33.override { withWebKit = true; };
    };
}).overrideAttrs (old: rec {
  version = "2.4.0-beta";
  src = pkgs.fetchFromGitHub {
    owner = "OrcaSlicer";
    repo = "OrcaSlicer";
    tag = "v${version}";
    hash = "sha256-bx4faVtEkcqBXzSXBXIsntDA4EFxDxWyUeI583tYhdw=";
  };
  patches = builtins.filter
    (p: !(lib.hasInfix "7650" (toString p)))
    (old.patches or [ ]);
}))
```

Add that to your system packages and you are good.
