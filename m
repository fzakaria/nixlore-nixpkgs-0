From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.weasyprint
Date: Tue, 06 Jan 2026 09:26:18 +0000
Message-ID: <476202.c3713885284@nixpkgs.nixlore.dev>
In-Reply-To: <476202@nixpkgs.nixlore.dev>
References: <476202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476202#issuecomment-3713885284
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until #477155 is merged and lands in nixos-unstable the following overlay can be used to fix the build failure:

```nix
final: prev: {
  # https://github.com/NixOS/nixpkgs/pull/477155
  python3 = prev.python3.override {
    packageOverrides = pyfinal: pyprev: {
      weasyprint = pyprev.weasyprint.overrideAttrs (attrs: {
        disabledTests = attrs.disabledTests ++ [ "test_2d_transform" ];
      });
    };
  };
```
