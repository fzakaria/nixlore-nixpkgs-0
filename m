From: "Kaukov" <Kaukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqlit-tui: dependency paramiko v4.0.0 onwards breaks SSH tunneling support
Date: Sat, 26 Sep 2026 08:09:20 +0000
Message-ID: <566760.c5844498193@nixpkgs.nixlore.dev>
In-Reply-To: <566760@nixpkgs.nixlore.dev>
References: <566760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566760#issuecomment-5844498193
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, you can even do that yourself for the time being, though unfortunately, it's a bit more contrived for python libraries and applications. See https://wiki.nixos.org/wiki/Overlays#Python_Packages_Overlay for an example.

Overriding `paramiko` globally causes many build failures. However, overriding `sqlit-tui` and its own `python3Packages` did the trick perfectly fine:

```nix
{ lib, ... }:

final: prev: {
  sqlit-tui = prev.sqlit-tui.override {
    python3Packages = prev.python3.pkgs.overrideScope (
      pyfinal: pyprev: {
        paramiko = pyprev.buildPythonPackage rec {
          pname = "paramiko";
          version = "3.5.1";
          pyproject = true;

          src = pyprev.fetchPypi {
            inherit pname version;
            hash = "sha256-ssZlvEWyshW9fX8DmQGxSwZ9oA86EeZkCZX9WPJmSCI=";
          };

          build-system = [ pyfinal.setuptools ];

          dependencies = with pyfinal; [
            bcrypt
            cryptography
            pynacl
          ];

          optional-dependencies = {
            gssapi = with pyfinal; [
              pyasn1
              gssapi
            ];
            ed25519 = [ ];
            invoke = with pyfinal; [ invoke ];
          };

          nativeCheckInputs =
            with pyfinal;
            [
              icecream
              mock
              pytestCheckHook
              pytest-relaxed
            ]
            ++ lib.flatten (builtins.attrValues optional-dependencies);

          patches = [
            # Fix usage of dsa keys
            # https://github.com/paramiko/paramiko/pull/1606/
            (prev.fetchpatch {
              url = "https://github.com/paramiko/paramiko/commit/18e38b99f515056071fb27b9c1a4f472005c324a.patch";
              hash = "sha256-bPDghPeLo3NiOg+JwD5CJRRLv2VEqmSx1rOF2Tf8ZDA=";
            })
          ];
        };
      }
    );
  };
}
```

Now I'm wondering whether it's feasible, valid, or even possible to do this for nixpkgs. It's a niche package with an even nicher dependency for a specific use-case, and because of this change it pulls a lot of older dependencies. Is there an official procedure or guidelines for cases such as this one, other than creating a local overlay?
