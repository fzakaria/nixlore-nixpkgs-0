From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_opencascade-occt:_7.8.1=E2=86=92_7.9.3?=
Date: Tue, 03 Feb 2026 20:04:25 +0000
Message-ID: <486359.rc2760780236@nixpkgs.nixlore.dev>
In-Reply-To: <486359.patch.ccdb233c3647@nixpkgs.nixlore.dev>
References: <486359@nixpkgs.nixlore.dev> <486359.patch.ccdb233c3647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486359#discussion_r2760780236
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -15,34 +14,19 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Open-Cascade-SAS";
> +    repo = "OCCT";
> +    tag = "V${finalAttrs.version}";
> +    hash = "sha256-Zp4m+f1wrzynoCrzIwvYELUXsY/NQIBY+HFk5UteufI=";
>    };
>  
> -  patches = [

```suggestion
  patches = lib.optionals (lib.versionOlder finalAttrs.version "7.9") [
    # fix compilation on darwin against latest version of freetype
    # https://gitlab.freedesktop.org/freetype/freetype/-/merge_requests/330
    (fetchpatch {
      url = "https://github.com/Open-Cascade-SAS/OCCT/commit/7236e83dcc1e7284e66dc61e612154617ef715d6.diff";
      hash = "sha256-NoC2mE3DG78Y0c9UWonx1vmXoU4g5XxFUT3eVXqLU60=";
    })
  ];
```
keep fetchpatch, we still need patch for opencascade_7_6{_1,_2}
also drop the patch in opencascade-occt_7_6_1 defined in all-packages.nix (essentially the same as above)
