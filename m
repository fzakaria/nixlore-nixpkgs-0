From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-media-driver: `Bus error (core dumped)` on Intel Arc B580 (Battlemage)
Date: Fri, 04 Sep 2026 11:42:38 +0000
Message-ID: <506234.c5539945238@nixpkgs.nixlore.dev>
In-Reply-To: <506234@nixpkgs.nixlore.dev>
References: <506234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506234#issuecomment-5539945238
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the mean time I fixed it by updating media driver

overlay.nix
```nix
  # workaround for vainfo crash, see https://github.com/nixos/nixpkgs/issues/506234
  intel-media-driver = prev.intel-media-driver.overrideAttrs {
    version = "26.3.3";
    src = prev.fetchFromGitHub {
      owner = "intel";
      repo = "media-driver";
      tag = "intel-media-26.3.3";
      hash = "sha256-MhGNMMJZmWyRqtoh1p/URxyWU3Y9BOCpsJ1UAS1VI+A=";
    };
  };
```
