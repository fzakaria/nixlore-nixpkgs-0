From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openra_2019
Date: Sun, 01 Mar 2026 13:42:48 +0000
Message-ID: <473026.c3979979125@nixpkgs.nixlore.dev>
In-Reply-To: <473026@nixpkgs.nixlore.dev>
References: <473026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473026#issuecomment-3979979125
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petrzjunior how are you building this? Hydra doesn't show the failure because it uses substituters, and as a result won't rebuild the FOD. 

I just rebuilt and get the same failure off HEAD of master nixpkgs (4868e994de79bd9ff36581d73978549c35bc614d):

```
nix-build --expr 'with import /home/jrestivo/dev/nixpkgs {config.allowUnfree = true;};  openra_2019.src' --substituters ""
this derivation will be built:
  /nix/store/myq3zz29vhwpc2bkhd98d6ig9qpfld3l-source.drv
building '/nix/store/myq3zz29vhwpc2bkhd98d6ig9qpfld3l-source.drv'...
structuredAttrs is enabled

trying https://github.com/OpenRA/OpenRA/archive/release-20190314.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
100 23.41M   0 23.41M   0      0 13.69M      0           00:01          7.33M
unpacking source archive /build/download.tar.gz
Fetching StyleCopPlus from NuGet
../noget.sh: line 19: unzip: not found
error: Cannot build '/nix/store/myq3zz29vhwpc2bkhd98d6ig9qpfld3l-source.drv'.
       Reason: builder failed with exit code 127.
       Output paths:
         /nix/store/51c57vsrlrg3v8zmhldcc9f4r9za2wrz-source
       Last 10 log lines:
       > structuredAttrs is enabled
       >
       > trying https://github.com/OpenRA/OpenRA/archive/release-20190314.tar.gz
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > 100 23.41M   0 23.41M   0      0 13.69M      0           00:01          7.33M
       > unpacking source archive /build/download.tar.gz
       > Fetching StyleCopPlus from NuGet
       > ../noget.sh: line 19: unzip: not found
       For full logs, run:
         nix log /nix/store/myq3zz29vhwpc2bkhd98d6ig9qpfld3l-source.drv
```
