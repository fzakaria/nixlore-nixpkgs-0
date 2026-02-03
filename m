From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_opencascade-occt:_7.8.1=E2=86=92_7.9.3?=
Date: Tue, 03 Feb 2026 22:17:47 +0000
Message-ID: <486359.rc2761230930@nixpkgs.nixlore.dev>
In-Reply-To: <486359.rc2760787515@nixpkgs.nixlore.dev>
References: <486359@nixpkgs.nixlore.dev> <486359.rc2760787515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486359#discussion_r2761230930
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -15,34 +14,19 @@
> [...]
> -    (fetchpatch {
> -      url = "https://github.com/Open-Cascade-SAS/OCCT/commit/7236e83dcc1e7284e66dc61e612154617ef715d6.diff";
> -      hash = "sha256-NoC2mE3DG78Y0c9UWonx1vmXoU4g5XxFUT3eVXqLU60=";
> -    })
> -
> -    # patch does not apply against 7.9+, it was submitted upstream for future
> -    # inclusion: https://github.com/Open-Cascade-SAS/OCCT/pull/683
> -    ./vtk-draw-conditional-glx.patch

Sorry for the prev unvaild postPatch, src/Draw/TOOLKITS.cmake is available in OCCT's master branch only, we have to use adm/MODULES instead. 
This postPatch should work now (now tested on aarch64-darwin, also add condition withVtk to reduce the num of downstream packages this unstable postPatch might affect, so only downstream consumer that build occt with vtk support will care for this):
```
  # Exclude TKIVtkDraw toolkits cause VTK has no glx support on darwin
  postPatch = lib.optionalString (withVtk && stdenv.hostPlatform.isDarwin) ''
    substituteInPlace adm/MODULES \
      --replace-fail "TKIVtkDraw" ""
  '';
```

I will run nixpkgs-review -p opencascade-occt -p opencascade-occt.tests.withVtk to valid this.
