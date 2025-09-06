From: "sigmike" <sigmike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: segfault on startup
Date: Sat, 06 Sep 2025 12:42:21 +0000
Message-ID: <439075.c3262080184@nixpkgs.nixlore.dev>
In-Reply-To: <439075@nixpkgs.nixlore.dev>
References: <439075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439075#issuecomment-3262080184
X-GitHub-Login: sigmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did that:
```
  nixpkgs.overlays = [
    (final: prev: {
      # Fix for "File already exists in database" crash at startup
      monado = prev.monado.overrideAttrs (old: {
        buildInputs = builtins.filter (x: x != prev.opencv) old.buildInputs;
        cmakeFlags = (old.cmakeFlags or []) ++ [
          "-DBUILD_WITH_OPENCV=OFF"
        ];
      });
    })
  ];
```
