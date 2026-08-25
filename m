From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: treefmt: and fmt SIGSEGV for package update textadept
Date: Tue, 25 Aug 2026 04:01:25 +0000
Message-ID: <555755.c5404905713@nixpkgs.nixlore.dev>
In-Reply-To: <555755@nixpkgs.nixlore.dev>
References: <555755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555755#issuecomment-5404905713
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only CI failure I'm seeing is because it's not passing the formatting check.

https://github.com/NixOS/nixpkgs/actions/runs/32707523588/job/97371781136?pr=555186#step:5:441
```
error: Cannot build '/nix/store/hwwj632amz5iiizcam54cgnh5x6s241j-treefmt-with-config-check.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6wqhbcf1z0757blagga00d5swldd8m8z-treefmt-with-config-check
       Last 25 log lines:
       > index f9069e93d..672c0235c 100644
       > --- a/pkgs/by-name/te/textadept/package.nix
       > +++ b/pkgs/by-name/te/textadept/package.nix
       > @@ -27,10 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
       >      qt6.wrapQtAppsHook
       >    ];
       >  
       > -  buildInputs = lib.optionals withQt [ 
       > -    qt6.qtbase
       > -    qt6.qt5compat
       > -  ] ++ lib.optionals withCurses ncurses;
       > +  buildInputs =
       > +    lib.optionals withQt [
       > +      qt6.qtbase
       > +      qt6.qt5compat
       > +    ]
       > +    ++ lib.optionals withCurses ncurses;
       >  
       >    cmakeFlags =
       >      lib.optional withQt [ "-DQT=ON" ]
       > @@ -65,4 +67,3 @@ stdenv.mkDerivation (finalAttrs: {
       >      mainProgram = "textadept";
       >    };
       >  })
       > -
       For full logs, run:
         nix log /nix/store/hwwj632amz5iiizcam54cgnh5x6s241j-treefmt-with-config-check.drv
Some files are not properly formatted
Please format them by going to the Nixpkgs root directory and running one of:
  nix-shell --run treefmt
  nix develop --command treefmt
  nix fmt
Make sure your branch is up to date with master; rebase if not.
If you're having trouble, please ping @NixOS/nix-formatting
Error: Process completed with exit code 1.

```
