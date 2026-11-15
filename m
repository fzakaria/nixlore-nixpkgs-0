From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmasterpassword{,-wayland}: fix broken char literals
Date: Sun, 15 Nov 2026 19:16:17 +0000
Message-ID: <588590.rc4579816347@nixpkgs.nixlore.dev>
In-Reply-To: <588590.patch.681410e2f533@nixpkgs.nixlore.dev>
References: <588590@nixpkgs.nixlore.dev> <588590.patch.681410e2f533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588590#discussion_r4579816347
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmasterpassword/package.nix b/pkgs/by-name/qm/qmasterpassword/package.nix
> @@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-kNVdE42JFzl6HO84b793gseMhcDyiGzQCmhh6zh2epc=";
>    };
>  
> +  patches = [ ./fix-char-literals.patch ];

```suggestion
  patches = [
    (fetchpatch {
      name = "fix-identicon-with-c++20.patch";
      url = "https://github.com/bkueng/qMasterPassword/commit/2b222bc2dba70b3f77e8cd8b4862f47ac170e2b6.patch";
      hash = "sha256-HnDtMyDoYOsxtvXhq42uZfm+hhr+G4FCGy1m+SYui7U=";
    })
  ];
```
