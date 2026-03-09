From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Mon, 09 Mar 2026 08:06:10 +0000
Message-ID: <495715.r3913560542@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#pullrequestreview-3913560542
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I could not built `font-awesome_4`, `font-awesome_5`, nor `font-awesome_6`.

I can built `font-awesome_7` successfully, and I can built `font-awesome_4`, `font-awesome_5`, `font-awesome_6`, and `font-awesome_7` on `master` branch (315ea999ee60f3bfb9122ccdbe3827a104b525a6).

Script to reproduce:

```
# on `installfonts-hook` branch

for i in font-awesome_4 font-awesome_5 font-awesome_6
do
  nix-build -I nixpkgs=. --keep-failed --keep-going --show-trace -o "$i" -A pkgs."$i"
  echo
done
```

Result:

```
this derivation will be built:
  /nix/store/lkdxdnaqagmwq4cm3s313qhnigfk4b98-font-awesome-4.7.0.drv
building '/nix/store/lkdxdnaqagmwq4cm3s313qhnigfk4b98-font-awesome-4.7.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/xa61c71hbcd6wfwa8l5qzfz5lwnzc1k3-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
no Makefile or custom installPhase, doing nothing
install: will not overwrite just-created '/nix/store/lb6vbyv013px1mnp62lh1cyh9ylhd6n8-font-awesome-4.7.0/share/fonts/truetype/fontawesome-webfont.ttf' with './src/3.2.1/assets/font-awesome/font/fontawesome-webfont.ttf'
install: will not overwrite just-created '/nix/store/lb6vbyv013px1mnp62lh1cyh9ylhd6n8-font-awesome-4.7.0/share/fonts/truetype/fontawesome-webfont.ttf' with './src/assets/font-awesome/fonts/fontawesome-webfont.ttf'
note: keeping build directory '/nix/var/nix/builds/nix-73627-3614113840/build'
error: Cannot build '/nix/store/lkdxdnaqagmwq4cm3s313qhnigfk4b98-font-awesome-4.7.0.drv'.
       Reason: builder failed with exit code 123.
       Output paths:
         /nix/store/lb6vbyv013px1mnp62lh1cyh9ylhd6n8-font-awesome-4.7.0
       Last 13 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/xa61c71hbcd6wfwa8l5qzfz5lwnzc1k3-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > no Makefile or custom installPhase, doing nothing
       > install: will not overwrite just-created '/nix/store/lb6vbyv013px1mnp62lh1cyh9ylhd6n8-font-awesome-4.7.0/share/fonts/truetype/fontawesome-webfont.ttf' with './src/3.2.1/assets/font-awesome/font/fontawesome-webfont.ttf'
       > install: will not overwrite just-created '/nix/store/lb6vbyv013px1mnp62lh1cyh9ylhd6n8-font-awesome-4.7.0/share/fonts/truetype/fontawesome-webfont.ttf' with './src/assets/font-awesome/fonts/fontawesome-webfont.ttf'
       For full logs, run:
         nix-store -l /nix/store/lkdxdnaqagmwq4cm3s313qhnigfk4b98-font-awesome-4.7.0.drv

this derivation will be built:
  /nix/store/1fzgd97l97l26zf5hv73bj3vy1s4x2wx-font-awesome-5.15.4.drv
building '/nix/store/1fzgd97l97l26zf5hv73bj3vy1s4x2wx-font-awesome-5.15.4.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/chf36v3x7sgcfgy3g4jf1iz3za8h3a24-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
no Makefile or custom installPhase, doing nothing
install: will not overwrite just-created '/nix/store/5wir3w36ch1yxdzkrxykn3sphqs21s0s-font-awesome-5.15.4/share/fonts/truetype/fa-brands-400.ttf' with './webfonts/fa-brands-400.ttf'
install: will not overwrite just-created '/nix/store/5wir3w36ch1yxdzkrxykn3sphqs21s0s-font-awesome-5.15.4/share/fonts/truetype/fa-solid-900.ttf' with './webfonts/fa-solid-900.ttf'
install: will not overwrite just-created '/nix/store/5wir3w36ch1yxdzkrxykn3sphqs21s0s-font-awesome-5.15.4/share/fonts/truetype/fa-regular-400.ttf' with './webfonts/fa-regular-400.ttf'
note: keeping build directory '/nix/var/nix/builds/nix-73720-4036373450/build'
error: Cannot build '/nix/store/1fzgd97l97l26zf5hv73bj3vy1s4x2wx-font-awesome-5.15.4.drv'.
       Reason: builder failed with exit code 123.
       Output paths:
         /nix/store/5wir3w36ch1yxdzkrxykn3sphqs21s0s-font-awesome-5.15.4
       Last 14 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/chf36v3x7sgcfgy3g4jf1iz3za8h3a24-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > no Makefile or custom installPhase, doing nothing
       > install: will not overwrite just-created '/nix/store/5wir3w36ch1yxdzkrxykn3sphqs21s0s-font-awesome-5.15.4/share/fonts/truetype/fa-brands-400.ttf' with './webfonts/fa-brands-400.ttf'
       > install: will not overwrite just-created '/nix/store/5wir3w36ch1yxdzkrxykn3sphqs21s0s-font-awesome-5.15.4/share/fonts/truetype/fa-solid-900.ttf' with './webfonts/fa-solid-900.ttf'
       > install: will not overwrite just-created '/nix/store/5wir3w36ch1yxdzkrxykn3sphqs21s0s-font-awesome-5.15.4/share/fonts/truetype/fa-regular-400.ttf' with './webfonts/fa-regular-400.ttf'
       For full logs, run:
         nix-store -l /nix/store/1fzgd97l97l26zf5hv73bj3vy1s4x2wx-font-awesome-5.15.4.drv

this derivation will be built:
  /nix/store/kfvfizkbv9p0jpj2yx8wa6g6axdp290k-font-awesome-6.7.2.drv
building '/nix/store/kfvfizkbv9p0jpj2yx8wa6g6axdp290k-font-awesome-6.7.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/60jlwpffwgihjp5vln35z14p150sbki1-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
no Makefile or custom installPhase, doing nothing
install: will not overwrite just-created '/nix/store/zcka2hkz1q1djm1s1qmhz63xzw4svdfk-font-awesome-6.7.2/share/fonts/truetype/fa-brands-400.ttf' with './webfonts/fa-brands-400.ttf'
install: will not overwrite just-created '/nix/store/zcka2hkz1q1djm1s1qmhz63xzw4svdfk-font-awesome-6.7.2/share/fonts/truetype/fa-solid-900.ttf' with './webfonts/fa-solid-900.ttf'
install: will not overwrite just-created '/nix/store/zcka2hkz1q1djm1s1qmhz63xzw4svdfk-font-awesome-6.7.2/share/fonts/truetype/fa-v4compatibility.ttf' with './webfonts/fa-v4compatibility.ttf'
install: will not overwrite just-created '/nix/store/zcka2hkz1q1djm1s1qmhz63xzw4svdfk-font-awesome-6.7.2/share/fonts/truetype/fa-regular-400.ttf' with './webfonts/fa-regular-400.ttf'
note: keeping build directory '/nix/var/nix/builds/nix-73813-4286227166/build'
error: Cannot build '/nix/store/kfvfizkbv9p0jpj2yx8wa6g6axdp290k-font-awesome-6.7.2.drv'.
       Reason: builder failed with exit code 123.
       Output paths:
         /nix/store/zcka2hkz1q1djm1s1qmhz63xzw4svdfk-font-awesome-6.7.2
       Last 15 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/60jlwpffwgihjp5vln35z14p150sbki1-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > no Makefile or custom installPhase, doing nothing
       > install: will not overwrite just-created '/nix/store/zcka2hkz1q1djm1s1qmhz63xzw4svdfk-font-awesome-6.7.2/share/fonts/truetype/fa-brands-400.ttf' with './webfonts/fa-brands-400.ttf'
       > install: will not overwrite just-created '/nix/store/zcka2hkz1q1djm1s1qmhz63xzw4svdfk-font-awesome-6.7.2/share/fonts/truetype/fa-solid-900.ttf' with './webfonts/fa-solid-900.ttf'
       > install: will not overwrite just-created '/nix/store/zcka2hkz1q1djm1s1qmhz63xzw4svdfk-font-awesome-6.7.2/share/fonts/truetype/fa-v4compatibility.ttf' with './webfonts/fa-v4compatibility.ttf'
       > install: will not overwrite just-created '/nix/store/zcka2hkz1q1djm1s1qmhz63xzw4svdfk-font-awesome-6.7.2/share/fonts/truetype/fa-regular-400.ttf' with './webfonts/fa-regular-400.ttf'
       For full logs, run:
         nix-store -l /nix/store/kfvfizkbv9p0jpj2yx8wa6g6axdp290k-font-awesome-6.7.2.drv
```
