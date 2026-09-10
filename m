From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadabra2: fix build
Date: Thu, 10 Sep 2026 16:53:35 +0000
Message-ID: <561948.rc3981497672@nixpkgs.nixlore.dev>
In-Reply-To: <561948.patch.c4f848b9ec95@nixpkgs.nixlore.dev>
References: <561948@nixpkgs.nixlore.dev> <561948.patch.c4f848b9ec95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561948#discussion_r3981497672
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cadabra2/package.nix b/pkgs/by-name/ca/cadabra2/package.nix

```suggestion
};

  patches = [
    # Backport a MicroTeX fix for fontconfig >= 2.18.
    # Remove once cadabra2 updates its MicroTeX submodule to 7944eb4 or later.
    (fetchpatch2 {
      name = "microtex-fix-recent-fontconfig-build.patch";
      url = "https://github.com/kpeeters/MicroTeX/commit/7944eb496dec1b7ff8af4c13e0cfee279eea30b8.patch?full_index=1";
      extraPrefix = "submodules/microtex/";
      stripLen = 1;
      hash = "sha256-mobQF8uZGF1bdddYoyAxrZ4XhbMwUuK8kLwjmVrZZh0=";
    })
  ];
```

The same fix has already landed in [Cadabra's own MicroTeX fork](https://github.com/kpeeters/MicroTeX/commit/7944eb496dec1b7ff8af4c13e0cfee279eea30b8), so the fix itself looks good to me. Maybe use the upstream commit directly in `patches` instead of `substituteInPlace`.
