From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lixPackageSets.latest.lix
Date: Tue, 23 Jun 2026 20:47:26 +0000
Message-ID: <534713.c4783334571@nixpkgs.nixlore.dev>
In-Reply-To: <534713@nixpkgs.nixlore.dev>
References: <534713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534713#issuecomment-4783334571
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone finding this issue, I've used the following override to pin the last working version of curl as suggested in the thread:
```nix
  ## Lix
  nix.package = pkgs.lixPackageSets.latest.lix.override {
    # broken since 8.20.0 (with patch) for this use-case
    curl = pkgs.curl.overrideAttrs {
      version = "8.20.0";
      src = pkgs.fetchurl {
        urls = [
          "https://curl.haxx.se/download/curl-8.20.0.tar.xz"
          "https://github.com/curl/curl/releases/download/curl-8_20_0/curl-8.20.0.tar.xz"
        ];
        hash = "sha256-Y/4twUi6DOromSLvg49+XJRicsLni3xZ+rS3nTziuJY=";
      };
      patches = [];
    };
  };
```
