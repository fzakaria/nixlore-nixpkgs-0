From: "aaronchall" <aaronchall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quarto: exception when building with syntax highlighting
Date: Wed, 10 Jun 2026 06:59:02 +0000
Message-ID: <519484.c4667477454@nixpkgs.nixlore.dev>
In-Reply-To: <519484@nixpkgs.nixlore.dev>
References: <519484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519484#issuecomment-4667477454
X-GitHub-Login: aaronchall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like pandoc is being called from quarto with a new option only available on 3.8+ (see https://pandoc.org/releases.html#pandoc-3.8-2025-09-06 ) and nixpkgs is still on 3.7, and yes, it seems a pandoc version bump would solve it - but the new version is not in unstable yet. I attempted a bump to 3.9, and couldn't get the requirements right (I got all the way down to hslua-module-zip!), and 3.8 I couldn't get the tests to pass on any of the pandoc versions.

Perhaps quarto should downgrade until pandoc and the other Haskell packages can all be upgraded?

Meanwhile, this works to get past the error if you're running into a wall with quarto, via a let declaration:

```nix
    patchedQuarto = pkgs.quarto.overrideAttrs (oldAttrs: {
      postPatch = (oldAttrs.postPatch or "") + ''
        substituteInPlace bin/quarto.js \
          --replace-fail "syntax-highlighting" "highlight-style"
      '';
    });
```

Then just add `patchedQuarto` to your `environment.systemPackages` (see substitute family of functions here: https://nixos.org/manual/nixpkgs/stable/#fun-substitute )

Here it is with my Python packages:

```
    myPythonPackages = ps: with ps; [
      requests
      jupyterlab
      pandas
      statsmodels
      ipython
      scikit-learn
      sympy
    ];
    patchedQuarto = (pkgs.quarto.override {
        extraPythonPackages = myPythonPackages;
      }).overrideAttrs (oldAttrs: {
      postPatch = (oldAttrs.postPatch or "") + ''
        substituteInPlace bin/quarto.js \
          --replace-fail "syntax-highlighting" "highlight-style"
      '';
    });
```
