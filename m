From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Thu, 15 Jan 2026 23:22:29 +0000
Message-ID: <473846.c3757351853@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3757351853
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ cd /home/jrestivo/dev/nixpkgs && echo '
    (fetchurl { url = "http://A.com/f.tar.gz"; sha256 = "0000000000000000000000000000000000000000000000000000"; }).drvPath
    (fetchurl { url = "http://B.com/f.tar.gz"; sha256 = "0000000000000000000000000000000000000000000000000000"; }).drvPath
    (fetchurl { url = "http://A.com/f.tar.gz"; sha256 = "0000000000000000000000000000000000000000000000000000"; }).outPath
    (fetchurl { url = "http://B.com/f.tar.gz"; sha256 = "0000000000000000000000000000000000000000000000000000"; }).outPath
    ' | nix repl --expr 'import ./. {}'
Nix 2.33.0
Type :? for help.
Loading installable ''...
Added 25833 variables.
AAAAAASomeThingsFailToEvaluate, AMB-plugins, ArchiSteamFarm, AusweisApp2, CHOWTapeModel, ChowCentaur, ChowKick, ChowPhaser, CoinMP, CuboCore, DisnixWebService, EBTKS, EmptyEpsilon, FIL-plugins, Fabric, HentaiAtHome, LAStools, LASzip, LASzip2, LPCNet
... and 25813 more; view with :ll

"/nix/store/41dz08qxrijxqyg0188xzzs3gjjx3q0y-f.tar.gz.drv"

"/nix/store/mb86rjrf9a324f9vc2vbfli7hzg534dc-f.tar.gz.drv"

"/nix/store/zkcb7ybhkci0qd7i1xsng76zfm44hm2i-f.tar.gz"

"/nix/store/zkcb7ybhkci0qd7i1xsng76zfm44hm2i-f.tar.gz"
```

Just as an example, the outPath is the same but the drvPath is different (thankfully haha)
