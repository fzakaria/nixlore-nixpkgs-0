From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: microsoft-edge
Date: Thu, 19 Feb 2026 14:40:05 +0000
Message-ID: <492012.c3927712940@nixpkgs.nixlore.dev>
In-Reply-To: <492012@nixpkgs.nixlore.dev>
References: <492012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492012#issuecomment-3927712940
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone needs a temporary workaround, override the package attributes to reference the last working link.

```nix
    # Pin Microsoft Edge to last working build on Linux.
    # @upstream-issue https://github.com/NixOS/nixpkgs/pull/490349
    # @upstream-issue https://github.com/NixOS/nixpkgs/issues/492012
    # Overrides the package to use the previous stable 144.0.3719.115 version.
    microsoft-edge =
      let
        version = "144.0.3719.115";
      in
      prev.microsoft-edge.overrideAttrs (_old: {
        inherit version;
        src = final.fetchurl {
          url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_${version}-1_amd64.deb";
          hash = "sha256-HoV2D51zxewFwwu92efEDgohu1yJf1UyjekO3YWZqPc=";
        };
      });
```

Hat tip to @Daholli!
