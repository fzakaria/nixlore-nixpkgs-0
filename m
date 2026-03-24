From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 9.0.8 -> 10.0.0
Date: Tue, 24 Mar 2026 23:01:49 +0000
Message-ID: <502580.c4121971487@nixpkgs.nixlore.dev>
In-Reply-To: <502580@nixpkgs.nixlore.dev>
References: <502580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502580#issuecomment-4121971487
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502580`
Commit: `5c1e4e201d579ed020b055fd2d8f26ee0c9b9cdb`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- interactive-html-bom
- interactive-html-bom.dist
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist

  :white_check_mark: 20 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- python313Packages.kicad
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.kicad
- python314Packages.kicadcliwrapper
- python314Packages.kicadcliwrapper.dist
- python314Packages.pcbnewtransition
- python314Packages.pcbnewtransition.dist

---

Error logs: `x86_64-linux`

interactive-html-bom
<pre>Traceback (most recent call last):
  File &quot;/nix/store/j42rb38nd2dbr5lspxrxfpa6wpl7ys6w-interactive-html-bom-2.10.0/bin/.generate_interactive_bom-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/j42rb38nd2dbr5lspxrxfpa6wpl7ys6w-interactive-html-bom-2.10.0/lib/python3.13/site-packages/InteractiveHtmlBom/generate_interactive_bom.py&quot;, line 77, in main
    ibom.main(parser, config, logger)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/j42rb38nd2dbr5lspxrxfpa6wpl7ys6w-interactive-html-bom-2.10.0/lib/python3.13/site-packages/InteractiveHtmlBom/core/ibom.py&quot;, line 327, in main
    pcbdata, components = parser.parse()
                          ~~~~~~~~~~~~^^
  File &quot;/nix/store/j42rb38nd2dbr5lspxrxfpa6wpl7ys6w-interactive-html-bom-2.10.0/lib/python3.13/site-packages/InteractiveHtmlBom/ecad/kicad.py&quot;, line 829, in parse
    &quot;footprints&quot;: self.parse_footprints(),
                  ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/j42rb38nd2dbr5lspxrxfpa6wpl7ys6w-interactive-html-bom-2.10.0/lib/python3.13/site-packages/InteractiveHtmlBom/ecad/kicad.py&quot;, line 613, in parse_footprints
    for pad_dict in self.parse_pad(p):
                    ~~~~~~~~~~~~~~^^^
  File &quot;/nix/store/j42rb38nd2dbr5lspxrxfpa6wpl7ys6w-interactive-html-bom-2.10.0/lib/python3.13/site-packages/InteractiveHtmlBom/ecad/kicad.py&quot;, line 446, in parse_pad
    padstack.UnconnectedLayerMode() == padstack.UNCONNECTED_LAYER_MODE_REMOVE_ALL
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;PADSTACK&#x27; object has no attribute &#x27;UNCONNECTED_LAYER_MODE_REMOVE_ALL&#x27;</pre>

kikit
<pre>#   File &quot;/nix/store/vqaw4qxv275bmwxj2jkg9zpylims3cia-kikit-1.7.2/lib/python3.13/site-packages/kikit/panelize_ui.py&quot;, line 305, in doPanelization
#     panel.save(reconstructArcs=preset[&quot;post&quot;][&quot;reconstructarcs&quot;],
#     ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
#                refillAllZones=preset[&quot;post&quot;][&quot;refillzones&quot;],
#                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
#                edgeWidth=preset[&quot;post&quot;][&quot;edgewidth&quot;])
#                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
#   File &quot;/nix/store/vqaw4qxv275bmwxj2jkg9zpylims3cia-kikit-1.7.2/lib/python3.13/site-packages/kikit/panelize.py&quot;, line 571, in save
#     keepouts.append(self.addKeepout(clearanceArea))
#                     ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
#   File &quot;/nix/store/vqaw4qxv275bmwxj2jkg9zpylims3cia-kikit-1.7.2/lib/python3.13/site-packages/kikit/panelize.py&quot;, line 2052, in addKeepout
#     zone.SetDoNotAllowCopperPour(noCopper)
#     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# AttributeError: &#x27;ZONE&#x27; object has no attribute &#x27;SetDoNotAllowCopperPour&#x27;. Did you mean: &#x27;SetDoNotAllowFootprints&#x27;?
ok 38 Dumping preset with plugin
ok 39 Present a single board # skip PcbDraw is not available, skipping
ok 40 Steel stencils
ok 41 Steel stencils with cutout
ok 42 Printed stencils
make: *** [Makefile:40: test-system] Error 1</pre>
