From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Tue, 23 Dec 2025 15:46:18 +0000
Message-ID: <447173.c3687094704@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#issuecomment-3687094704
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/systemd/systemd/issues/40192

This was broken upstream in https://github.com/systemd/systemd/pull/38897, reverting that commit makes the test succeed again.

```nix
systemd.package = pkgs.systemd.overrideAttrs (prevAttrs: {
  patches = (prevAttrs.patches or [ ]) ++ [
    (pkgs.fetchpatch2 {
      url = "https://github.com/systemd/systemd/commit/e67e5145675b1849a554aeab4a32badd7d260f9f.diff";
      hash = "sha256-zo7qbSIdMt4YtT/VObmCODJ6hMd363DOBx9ktAznAOY=";
      revert = true;
    })
  ];
});
```
