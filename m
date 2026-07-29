From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] uhd: 4.9.0.1 -> 4.10.0.0
Date: Wed, 29 Jul 2026 18:30:19 +0000
Message-ID: <547121.c5121957325@nixpkgs.nixlore.dev>
In-Reply-To: <547121@nixpkgs.nixlore.dev>
References: <547121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547121#issuecomment-5121957325
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> oh, you're right, that is rough. i'm very confused, however. it seems like they're all stemming from `soapyuhd`,

Indeed e.g `nix why-depends --derivation --all -f. gqrx soapyuhd` gives:

```
/nix/store/b0nj19qz0fckd8a9j0z7mgz7m8jjg8vn-gqrx-2.17.7.drv
└───/nix/store/8ikk2vmfxpv0sls1lr9pq1hi21bax3rp-gr-osmosdr-0.2.6.drv
    └───/nix/store/cc2qmh46cbky5q4ir3jv81vqkbp3ph7n-soapysdr-0.8.1-unstable-2025-10-05-03.drv
        └───/nix/store/6b55x9xyg8xxlvpd878axhfp7l5ic01z-soapyuhd-0.4.1-unstable-2025-10-05.drv
```

Where `/nix/store/cc2qmh46cbky5q4ir3jv81vqkbp3ph7n-soapysdr-0.8.1-unstable-2025-10-05-03.drv` is `soapysdr-with-plugins`.

and that's already failing on master. i'm not sure why it's not showing on hydra ([hydra.nixos.org/job/nixpkgs/unstable/soapyuhd.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/unstable/soapyuhd.x86_64-linux)), but `nix-build -A soapyuhd` fails on current `master` and `nixpkgs-unstable` with those same errors for me. i'm very confused…
