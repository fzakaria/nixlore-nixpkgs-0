From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-color,openmoji-black: use installFonts hook
Date: Mon, 18 May 2026 16:12:10 +0000
Message-ID: <520425.c4479574593@nixpkgs.nixlore.dev>
In-Reply-To: <520425@nixpkgs.nixlore.dev>
References: <520425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520425#issuecomment-4479574593
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520425`
Commit: [`d2a4902910a5fcfc88bb1e2c58421d06d94df49d`](https://github.com/NixOS/nixpkgs/commit/d2a4902910a5fcfc88bb1e2c58421d06d94df49d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2a4902910a5fcfc88bb1e2c58421d06d94df49d..pull/520425/head))
Merge: [`fdbd62f7199c4b86f18651f378fe0a4aaa416e6f`](https://github.com/NixOS/nixpkgs/commit/fdbd62f7199c4b86f18651f378fe0a4aaa416e6f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/26040953115

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- openmoji-black
- openmoji-black.webfonts
- openmoji-color
- openmoji-color.webfonts

---

Error logs: `x86_64-linux`

openmoji-black
<pre>+ for method in &quot;${methods[@]}&quot;
+ sed &#x27;s/Color/Black/;&#x27; data/OpenMoji-Color.ttx
+ xmlstarlet edit --inplace --update &#x27;/ttFont/name/namerecord[@nameID=&quot;5&quot;][@platformID=&quot;3&quot;]&#x27; --value 17.0.0 /build/source/build/black/OpenMoji-black-glyf.ttx
+ mkdir -p /build/source/build/fonts/OpenMoji-black-glyf
+ ttx -m /build/source/build/black/OpenMoji-black-glyf.ttf -o /build/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf /build/source/build/black/OpenMoji-black-glyf.ttx
Compiling &quot;/build/source/build/black/OpenMoji-black-glyf.ttx&quot; to &quot;/build/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf&quot;...
Parsing &#x27;name&#x27; table...
+ woff2_compress /build/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf
Processing /build/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf =&gt; /build/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.woff2
Compressed 1106976 to 528624.
+ for colr_version in &quot;${maximumColorVersions[@]}&quot;
+ &#x27;[&#x27; -z &#x27;&#x27; &#x27;]&#x27;
+ continue
+ echo &#x27;Done building fonts!&#x27;
Done building fonts!
buildPhase completed in 41 minutes 34 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: will not overwrite just-created &#x27;/nix/store/7ky5zyn00xkpv6nl74jr689g7b3qqmy4-openmoji-17.0.0/share/fonts/truetype/OpenMoji-black-glyf.ttf&#x27; with &#x27;./build/black/OpenMoji-black-glyf.ttf&#x27;
install: will not overwrite just-created &#x27;/nix/store/7ky5zyn00xkpv6nl74jr689g7b3qqmy4-openmoji-17.0.0/share/fonts/truetype/OpenMoji-black-glyf.ttf&#x27; with &#x27;./build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf&#x27;</pre>

openmoji-color
<pre>[13495/13497] /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13 -m nanoemoji.glue_together -v 0 --color_table SVG --target_font OpenMoji-color-glyf_colr_0.keep_glyph_names.ttf --donor_font MergeSource.picosvg.ttf --output_file OpenMoji-color-glyf_colr_0.keep_glyph_names.added_picosvg.ttf
I0518 16:10:28.801939 140737352796032 glue_together.py:223] Wrote OpenMoji-color-glyf_colr_0.keep_glyph_names.added_picosvg.ttf

[13495/13497] /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13 -m nanoemoji.glue_together -v 0 --color_table CBDT --target_font OpenMoji-color-glyf_colr_0.keep_glyph_names.added_picosvg.ttf --donor_font MergeSource.cbdt.ttf --output_file OpenMoji-color-glyf_colr_0.added_cbdt.ttf
[13496/13497] /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13 -m nanoemoji.glue_together -v 0 --color_table CBDT --target_font OpenMoji-color-glyf_colr_0.keep_glyph_names.added_picosvg.ttf --donor_font MergeSource.cbdt.ttf --output_file OpenMoji-color-glyf_colr_0.added_cbdt.ttf
I0518 16:10:33.964407 140737352796032 glue_together.py:223] Wrote OpenMoji-color-glyf_colr_0.added_cbdt.ttf

[13496/13497] /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13 -m nanoemoji.strip_glyph_names -v 0 OpenMoji-color-glyf_colr_0.added_cbdt.ttf /build/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf
[13497/13497] /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13 -m nanoemoji.strip_glyph_names -v 0 OpenMoji-color-glyf_colr_0.added_cbdt.ttf /build/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf
+ woff2_compress /build/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf
Processing /build/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf =&gt; /build/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.woff2
Compressed 26886080 to 17446562.
+ rm -rf /build/source/build/fonts/OpenMoji-color-glyf_colr_0
+ echo &#x27;Done building fonts!&#x27;
Done building fonts!
buildPhase completed in 1 hours 21 minutes 56 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: will not overwrite just-created &#x27;/nix/store/yqvy0fsizf032fhp50r3y0bb3aqdnl6l-openmoji-17.0.0/share/fonts/truetype/OpenMoji-color-glyf_colr_0.ttf&#x27; with &#x27;./build/color/OpenMoji-color-glyf_colr_0.ttf&#x27;
install: will not overwrite just-created &#x27;/nix/store/yqvy0fsizf032fhp50r3y0bb3aqdnl6l-openmoji-17.0.0/share/fonts/truetype/OpenMoji-color-colr0_svg.ttf&#x27; with &#x27;./build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf&#x27;</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- openmoji-black
- openmoji-black.webfonts
- openmoji-color
- openmoji-color.webfonts

---

Error logs: `aarch64-linux`

openmoji-black
<pre>+ for method in &quot;${methods[@]}&quot;
+ sed &#x27;s/Color/Black/;&#x27; data/OpenMoji-Color.ttx
+ xmlstarlet edit --inplace --update &#x27;/ttFont/name/namerecord[@nameID=&quot;5&quot;][@platformID=&quot;3&quot;]&#x27; --value 17.0.0 /build/source/build/black/OpenMoji-black-glyf.ttx
+ mkdir -p /build/source/build/fonts/OpenMoji-black-glyf
+ ttx -m /build/source/build/black/OpenMoji-black-glyf.ttf -o /build/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf /build/source/build/black/OpenMoji-black-glyf.ttx
Compiling &quot;/build/source/build/black/OpenMoji-black-glyf.ttx&quot; to &quot;/build/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf&quot;...
Parsing &#x27;name&#x27; table...
+ woff2_compress /build/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf
Processing /build/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf =&gt; /build/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.woff2
Compressed 1153689 to 534700.
+ for colr_version in &quot;${maximumColorVersions[@]}&quot;
+ &#x27;[&#x27; -z &#x27;&#x27; &#x27;]&#x27;
+ continue
+ echo &#x27;Done building fonts!&#x27;
Done building fonts!
buildPhase completed in 26 minutes 34 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: will not overwrite just-created &#x27;/nix/store/lwvi6274saxmamwvvp5f7dk1krsc74mc-openmoji-17.0.0/share/fonts/truetype/OpenMoji-black-glyf.ttf&#x27; with &#x27;./build/black/OpenMoji-black-glyf.ttf&#x27;
install: will not overwrite just-created &#x27;/nix/store/lwvi6274saxmamwvvp5f7dk1krsc74mc-openmoji-17.0.0/share/fonts/truetype/OpenMoji-black-glyf.ttf&#x27; with &#x27;./build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf&#x27;</pre>

openmoji-color
<pre>[13495/13497] /nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/bin/python3.13 -m nanoemoji.glue_together -v 0 --color_table SVG --target_font OpenMoji-color-glyf_colr_0.keep_glyph_names.ttf --donor_font MergeSource.picosvg.ttf --output_file OpenMoji-color-glyf_colr_0.keep_glyph_names.added_picosvg.ttf
I0518 15:47:28.047596 281474842447456 glue_together.py:223] Wrote OpenMoji-color-glyf_colr_0.keep_glyph_names.added_picosvg.ttf

[13495/13497] /nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/bin/python3.13 -m nanoemoji.glue_together -v 0 --color_table CBDT --target_font OpenMoji-color-glyf_colr_0.keep_glyph_names.added_picosvg.ttf --donor_font MergeSource.cbdt.ttf --output_file OpenMoji-color-glyf_colr_0.added_cbdt.ttf
[13496/13497] /nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/bin/python3.13 -m nanoemoji.glue_together -v 0 --color_table CBDT --target_font OpenMoji-color-glyf_colr_0.keep_glyph_names.added_picosvg.ttf --donor_font MergeSource.cbdt.ttf --output_file OpenMoji-color-glyf_colr_0.added_cbdt.ttf
I0518 15:47:32.583347 281474842447456 glue_together.py:223] Wrote OpenMoji-color-glyf_colr_0.added_cbdt.ttf

[13496/13497] /nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/bin/python3.13 -m nanoemoji.strip_glyph_names -v 0 OpenMoji-color-glyf_colr_0.added_cbdt.ttf /build/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf
[13497/13497] /nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/bin/python3.13 -m nanoemoji.strip_glyph_names -v 0 OpenMoji-color-glyf_colr_0.added_cbdt.ttf /build/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf
+ woff2_compress /build/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf
Processing /build/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf =&gt; /build/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.woff2
Compressed 27020781 to 17487200.
+ rm -rf /build/source/build/fonts/OpenMoji-color-glyf_colr_0
+ echo &#x27;Done building fonts!&#x27;
Done building fonts!
buildPhase completed in 58 minutes 50 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: will not overwrite just-created &#x27;/nix/store/si9yn1kfd13hblas1m3n235h1x7ldpwi-openmoji-17.0.0/share/fonts/truetype/OpenMoji-color-glyf_colr_0.ttf&#x27; with &#x27;./build/color/OpenMoji-color-glyf_colr_0.ttf&#x27;
install: will not overwrite just-created &#x27;/nix/store/si9yn1kfd13hblas1m3n235h1x7ldpwi-openmoji-17.0.0/share/fonts/truetype/OpenMoji-color-colr0_svg.ttf&#x27; with &#x27;./build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf&#x27;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- openmoji-black
- openmoji-black.webfonts
- openmoji-color
- openmoji-color.webfonts

---

Error logs: `aarch64-darwin`

openmoji-black
<pre>+ for method in &quot;${methods[@]}&quot;
+ sed &#x27;s/Color/Black/;&#x27; data/OpenMoji-Color.ttx
+ xmlstarlet edit --inplace --update &#x27;/ttFont/name/namerecord[@nameID=&quot;5&quot;][@platformID=&quot;3&quot;]&#x27; --value 17.0.0 /nix/build/nix-4009-2812969313/source/build/black/OpenMoji-black-glyf.ttx
+ mkdir -p /nix/build/nix-4009-2812969313/source/build/fonts/OpenMoji-black-glyf
+ ttx -m /nix/build/nix-4009-2812969313/source/build/black/OpenMoji-black-glyf.ttf -o /nix/build/nix-4009-2812969313/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf /nix/build/nix-4009-2812969313/source/build/black/OpenMoji-black-glyf.ttx
Compiling &quot;/nix/build/nix-4009-2812969313/source/build/black/OpenMoji-black-glyf.ttx&quot; to &quot;/nix/build/nix-4009-2812969313/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf&quot;...
Parsing &#x27;name&#x27; table...
+ woff2_compress /nix/build/nix-4009-2812969313/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf
Processing /nix/build/nix-4009-2812969313/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf =&gt; /nix/build/nix-4009-2812969313/source/build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.woff2
Compressed 1106980 to 528938.
+ for colr_version in &quot;${maximumColorVersions[@]}&quot;
+ &#x27;[&#x27; -z &#x27;&#x27; &#x27;]&#x27;
+ continue
+ echo &#x27;Done building fonts!&#x27;
Done building fonts!
buildPhase completed in 35 minutes 31 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: will not overwrite just-created &#x27;/nix/store/ibjjgck074810vvq11115vgyqsc6b7mp-openmoji-17.0.0/share/fonts/truetype/OpenMoji-black-glyf.ttf&#x27; with &#x27;./build/fonts/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf&#x27;
install: will not overwrite just-created &#x27;/nix/store/ibjjgck074810vvq11115vgyqsc6b7mp-openmoji-17.0.0/share/fonts/truetype/OpenMoji-black-glyf.ttf&#x27; with &#x27;./build/black/OpenMoji-black-glyf.ttf&#x27;</pre>

openmoji-color
<pre>[13495/13497] /nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/bin/python3.13 -m nanoemoji.glue_together -v 0 --color_table SVG --target_font OpenMoji-color-glyf_colr_0.keep_glyph_names.ttf --donor_font MergeSource.picosvg.ttf --output_file OpenMoji-color-glyf_colr_0.keep_glyph_names.added_picosvg.ttf
I0518 16:01:56.417828 8693359168 glue_together.py:223] Wrote OpenMoji-color-glyf_colr_0.keep_glyph_names.added_picosvg.ttf

[13495/13497] /nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/bin/python3.13 -m nanoemoji.glue_together -v 0 --color_table CBDT --target_font OpenMoji-color-glyf_colr_0.keep_glyph_names.added_picosvg.ttf --donor_font MergeSource.cbdt.ttf --output_file OpenMoji-color-glyf_colr_0.added_cbdt.ttf
[13496/13497] /nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/bin/python3.13 -m nanoemoji.glue_together -v 0 --color_table CBDT --target_font OpenMoji-color-glyf_colr_0.keep_glyph_names.added_picosvg.ttf --donor_font MergeSource.cbdt.ttf --output_file OpenMoji-color-glyf_colr_0.added_cbdt.ttf
I0518 16:02:00.376730 8693359168 glue_together.py:223] Wrote OpenMoji-color-glyf_colr_0.added_cbdt.ttf

[13496/13497] /nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/bin/python3.13 -m nanoemoji.strip_glyph_names -v 0 OpenMoji-color-glyf_colr_0.added_cbdt.ttf /nix/build/nix-4009-2812969312/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf
[13497/13497] /nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/bin/python3.13 -m nanoemoji.strip_glyph_names -v 0 OpenMoji-color-glyf_colr_0.added_cbdt.ttf /nix/build/nix-4009-2812969312/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf
+ woff2_compress /nix/build/nix-4009-2812969312/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf
Processing /nix/build/nix-4009-2812969312/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf =&gt; /nix/build/nix-4009-2812969312/source/build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.woff2
Compressed 26886104 to 17446080.
+ rm -rf /nix/build/nix-4009-2812969312/source/build/fonts/OpenMoji-color-glyf_colr_0
+ echo &#x27;Done building fonts!&#x27;
Done building fonts!
buildPhase completed in 1 hours 10 minutes 38 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: will not overwrite just-created &#x27;/nix/store/6a8mf1ybgf37wdnbg4vqs0xif9dc0sg3-openmoji-17.0.0/share/fonts/truetype/OpenMoji-color-glyf_colr_0.ttf&#x27; with &#x27;./build/color/OpenMoji-color-glyf_colr_0.ttf&#x27;
install: will not overwrite just-created &#x27;/nix/store/6a8mf1ybgf37wdnbg4vqs0xif9dc0sg3-openmoji-17.0.0/share/fonts/truetype/OpenMoji-color-colr0_svg.ttf&#x27; with &#x27;./build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf&#x27;</pre>
