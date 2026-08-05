From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_stirling-pdf_2.8.0_=E2=86=92_2.11.0?=
Date: Wed, 05 Aug 2026 12:46:33 +0000
Message-ID: <523283.c5191897414@nixpkgs.nixlore.dev>
In-Reply-To: <523283@nixpkgs.nixlore.dev>
References: <523283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523283#issuecomment-5191897414
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can always just do
> 
>   services.stirling-pdf =
>     let
>       pkgs-from-pr = import (fetchTarball {  # below is the commit rev from the merged PR 
>         url = "https://github.com/NixOS/nixpkgs/archive/da1cbfb3861d192eeef075aa8d121991d2f37f5d.tar.gz";
>         sha256 = "0lf8fswkd01n15wcyp8mw2gg80p3pcl4vyrirqb74va0k7i4a1x0";
>       }) { inherit (pkgs.stdenv.hostPlatform) system; };
>     in
>     {
>       enable = true;
>       package = pkgs-from-pr.stirling-pdf;
>       # ...
>     };
> 
> and you'll use the PR revision for only this package

Very cool! And I am reporting that it seems to be working ok:)
