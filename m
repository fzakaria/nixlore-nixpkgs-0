From: "kaimanhub" <kaimanhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix on aarch64-darwin (all nix versions probably)
Date: Sat, 10 Jan 2026 15:09:31 +0000
Message-ID: <476794.c3732984205@nixpkgs.nixlore.dev>
In-Reply-To: <476794@nixpkgs.nixlore.dev>
References: <476794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476794#issuecomment-3732984205
X-GitHub-Login: kaimanhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve installed the latest version of Nix (in my case, it’s Nix (Determinate Nix 3.15.1) 2.33.0), and I’ve found a workaround for now (though I know it’s not ideal). The trick is to add a skip test in the overlay.nix file:

```nix
nix = super.nixVersions.nix_2_31.overrideAttrs ({ doCheck = false; });
```
