From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix missing preview
Date: Sun, 21 Jun 2026 09:10:47 +0000
Message-ID: <531346.c4761485468@nixpkgs.nixlore.dev>
In-Reply-To: <531346@nixpkgs.nixlore.dev>
References: <531346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531346#issuecomment-4761485468
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not using this branch but the same changes work in my config as an override:
```nix
home.packages = [
  (pkgs.symlinkJoin {
    name = "orca-slicer-glx-fix";
    paths = [
      (pkgs.orca-slicer.override {
        withNvidiaGLWorkaround = true;
        glew = pkgs.glew.override { enableEGL = false; };
      })
    ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/orca-slicer --set GDK_BACKEND x11
    '';
  })
];
```

We should merge ASAP.
