From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.inkex: Fix schematron tests
Date: Fri, 23 Jan 2026 18:06:52 +0000
Message-ID: <483120.c3791577714@nixpkgs.nixlore.dev>
In-Reply-To: <483120@nixpkgs.nixlore.dev>
References: <483120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483120#issuecomment-3791577714
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/2s5ifhdxrh4i0hlrnapy8dk438s2agr1-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/wireframe_sphere.py"
       > Running phase: patchPhase
       > applying patch /nix/store/q4x631y0d9xxchclimk4yn4kylms9zlz-b04ab718b400778a264f2085bbc779faebc08368.patch
       > can't find file to patch at input line 3
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |--- a/share/extensions/inkex/tester/inkscape.extension.schema
       > |+++ b/share/extensions/inkex/tester/inkscape.extension.schema
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       > can't find file to patch at input line 24
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |--- a/share/extensions/inkex/tester/inx.py
       > |+++ b/share/extensions/inkex/tester/inx.py
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 2 out of 2 hunks ignored
       For full logs, run:
           nix log /nix/store/3sza5r5pa74l0mfsfgsbmf7dikxx0jn7-python3.13-inkex-3150a5b3b06f7e4c2104d9e8eb6dc448982bb2b0.drv
error: 1 dependencies of derivation '/nix/store/8r2gb1i15nakpi1c9q2m6rgcjn323p78-python3-3.13.11-env.drv' failed to build
error: 2 dependencies of derivation '/nix/store/gn0pb2hqnx1kbdm9fag4h0h2rxnkv7i0-inkstitch-3.2.2.drv' failed to build
```

you'll need to update `inkscape-extensions.inkstitch` package (`pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix`), as it inherits these patches but uses an older src checkout.
