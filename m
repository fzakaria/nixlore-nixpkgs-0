From: "marvix97" <marvix97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kde-rounded-corners
Date: Tue, 24 Feb 2026 15:43:10 +0000
Message-ID: <491834.c3953021470@nixpkgs.nixlore.dev>
In-Reply-To: <491834@nixpkgs.nixlore.dev>
References: <491834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491834#issuecomment-3953021470
X-GitHub-Login: marvix97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some digging and found out that it seems to be an incompatibility between kwin 6.6 and kde-rounded-corners. 

Looking through the upstream commits I've found [this one](https://github.com/matinlotfali/KDE-Rounded-Corners/commit/a952d11e44b53408ca810bfa9ea8b5e58848b101).

As a workaround, I've made an overlay to make the package build from today's latest commit and it works fine

```
environment.systemPackages = with pkgs; [
    ...
    (kde-rounded-corners.overrideAttrs (oldAttrs: {
      src = pkgs.fetchFromGitHub {
        owner = "matinlotfali";
        repo = "KDE-Rounded-Corners";
        rev = "2cf9329b31b3152e5513f7069c4bb11c765fdc6e";
        sha256 = "sha256-mVoLCnpWHC2qDouO97n2cmxiewLCokjnWl1I9tnkIN4=";
      };
    }))
    ...
  ];
```
