From: "xaolanx" <xaolanx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intell-media-sdk: build error
Date: Mon, 11 Aug 2025 06:25:09 +0000
Message-ID: <432403.c3173408612@nixpkgs.nixlore.dev>
In-Reply-To: <432403@nixpkgs.nixlore.dev>
References: <432403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432403#issuecomment-3173408612
X-GitHub-Login: xaolanx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can create overlay to force intel-media-sdk build use c++17 like this
  ```
nixpkgs.overlays = [
    (_self: super: {
      intel-media-sdk = super.intel-media-sdk.overrideAttrs (old: {
        cmakeFlags = old.cmakeFlags ++ ["-DCMAKE_CXX_STANDARD=17"];
        NIX_CFLAGS_COMPILE = "-std=c++17";
      });
    })
  ];
