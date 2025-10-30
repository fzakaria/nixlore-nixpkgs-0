From: "ezhevita" <ezhevita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vgmstream
Date: Thu, 30 Oct 2025 12:29:47 +0000
Message-ID: <456979.c3467758901@nixpkgs.nixlore.dev>
In-Reply-To: <456979@nixpkgs.nixlore.dev>
References: <456979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456979#issuecomment-3467758901
X-GitHub-Login: ezhevita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to compile it using these overrides:
```nix
(vgmstream.override {
  audacious-bare = null;
}).overrideAttrs
(old: {
  outputs = [ "out" ];
  cmakeFlags = old.cmakeFlags ++ [ "-DBUILD_AUDACIOUS=OFF" ];
})
```
