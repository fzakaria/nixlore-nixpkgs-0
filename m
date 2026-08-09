From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Sun, 09 Aug 2026 11:00:15 +0000
Message-ID: <471079.c5231157598@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#issuecomment-5231157598
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, I think what you basically want is this

OK that's pretty cool, I just know about `jupyter-kernel.create`. I tested it, Zed found ark kernel and can run it successfully. But one big issues left: it doesn't discover R installed packages as we intend.

From the investigation, I found that overriding wrapped R with packages in ark only puts the wrapped R on ark's `PATH`. Ark uses that R once, [running `R RHOME` to find the R installation](https://github.com/posit-dev/ark/blob/d90873cc9ab129415b46e00217f97df18a39795e/crates/harp/src/command.rs#L43-L62), then [loads `libR` directly](https://github.com/posit-dev/ark/blob/d90873cc9ab129415b46e00217f97df18a39795e/crates/harp/src/library.rs#L18-L36). It never execs rWrapper's bin wrappers, which are the only place `R_LIBS_SITE` was set. Thus, no installed package were found.

So I still need to wrap ark with `R_LIBS_SITE` prefix to be able to discover installed packages.

```nix
let
  rPackagesList = with pkgs.rPackages; [
    tidyverse
  ];
  arkWithPackages =
    pkgs.runCommand "${pkgs.ark.name}-with-r-packages"
      {
        buildInputs = [ pkgs.R ] ++ rPackagesList;
        nativeBuildInputs = [ pkgs.makeWrapper ];
      }
      ''
        mkdir -p $out/bin
        makeWrapper ${pkgs.ark}/bin/ark $out/bin/ark \
          --prefix R_LIBS_SITE : "$R_LIBS_SITE"
      '';
in
{
  environment = {
    sessionVariables = {
      JUPYTER_PATH = pkgs.jupyter-kernel.create {
        definitions = {
          r-ark = (pkgs.r-ark-kernel.override { ark = arkWithPackages; }).definition;
        };
      };
    };
  };
}
```

Since you already wrap ark with R prefix, can this be done in the package directly?

https://github.com/NixOS/nixpkgs/blob/3f4f6698ef1ad88902ac37bea722e60cb6b2f252/pkgs/by-name/ar/ark/package.nix#L40-L45
