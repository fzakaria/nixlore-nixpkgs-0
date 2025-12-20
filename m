From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: split unwrapped package, prepare for qt6 build
Date: Sat, 20 Dec 2025 22:35:39 +0000
Message-ID: <471324.c3678174134@nixpkgs.nixlore.dev>
In-Reply-To: <471324@nixpkgs.nixlore.dev>
References: <471324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471324#issuecomment-3678174134
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use `nix-diff` to weed out remaining changes:
```sh
git switch -d $(git merge-base krita-split-unwrapped origin/master)
OLD=$(nix-instantiate -A krita)
git switch -d krita-split-unwrapped
NEW=$(nix-instantiate -A krita)
nix-shell -p nix-diff --run "nix-diff $OLD $NEW"
```
Seems like the version of `mlt` has changed (nix-diff is not very readable without color):

nix-diff without color
```
$ nix-diff --color=never /nix/store/5vpcppmaw1c3j54sfrqn1gfx2w3897g8-krita-5.2.14.drv /nix/store/yli5lancvsk41y4733jgzhimr76bvijx-krita-5.2.14.drv
- /nix/store/5vpcppmaw1c3j54sfrqn1gfx2w3897g8-krita-5.2.14.drv:{out}
+ /nix/store/yli5lancvsk41y4733jgzhimr76bvijx-krita-5.2.14.drv:{out}
• The input derivation named `krita-plugin-gmic-3.2.4.1` differs
  - /nix/store/y2vkn4ksmq2vbqnr3mnvfc7mabxpwgdp-krita-plugin-gmic-3.2.4.1.drv:{out}
  + /nix/store/24xx6213zmj3b8dqq7aj65i9ahxq1air-krita-plugin-gmic-3.2.4.1.drv:{out}
  • The input derivation named `krita-unwrapped-5.2.14` differs
    - /nix/store/xmcfq5fi3i6n979r0kik8s02vrhdip16-krita-unwrapped-5.2.14.drv:{out}
    + /nix/store/vsp35cfy456vjji1m99cx54s2ir2ldbq-krita-unwrapped-5.2.14.drv:{out}
    • The input derivation named `mlt-7.34.1` differs
      - /nix/store/zks3714bpijwv7kgzrj2h7s29kjj9pkn-mlt-7.34.1.drv:{dev}
      + /nix/store/zxqg730wwgcvyvilma7dmzdx05ggl5qs-mlt-7.34.1.drv:{dev}
      • The set of input derivation names do not match:
          - libarchive-3.8.2
          - qtbase-5.15.18
          - qtsvg-5.15.18
          - wrap-qt5-apps-hook
      • The environments do not match:
          buildInputs=''
          /nix/store/y66pci58v5axqy1zyfw6ny2akl2hfmc1-gdk-pixbuf-2.44.4-dev /nix/store/fflpm8xyzp43i6bgqgfi8vyd9p8mbh6y-opencv-4.12.0 /nix/store/c1sg6zbmdq5pc8bw3h58563w7aw8p2c3-ffmpeg-8.0-dev /nix/store/41v6pf593lc9sxyq31kzq11zbmwyih3k-fftw-double-3.3.10-dev /nix/store/0ckm9xcxc5az3zabvsm70w7bfp17a8n9-frei0r-plugins-2.5.0 /nix/store/09kz7wj4l00w7q4xv2b6qsb4s72v808w-libdv-1.0.0 /nix/store/yn0h1y2xrlbpmgd7ns01ziwplzn41pl5-libjack2-1.9.22-dev /nix/store/qgnqnlng5aa23lzyc28x6sy215wmyb5n-libsamplerate-0.2.2-dev /nix/store/z8zr3qg620v77bzxdwhj47iy7rramch5-libvorbis-1.3.7-dev /nix/store/www785flca9qwyacn033z0p18p8vp00l-libxml2-2.15.1-dev /nix/store/vk99kqqqgm9f7q9s46jpw28i8fmfq9gm-movit-1.7.2-dev /nix/store/jmh33c45fklwqcr78lknm8xnldz9x81p-rtaudio-5.2.0 /nix/store/3v2i36qwxqx4mlrvgvclv17rh7slh5vy-rubberband-4.0.0 /nix/store/78b2w5sq6x639571s0gk9bfdafxwa1v7-sox-unstable-2021-05-09-dev /nix/store/57vikixfrlkvj4pi1rv6i89wxnig0d1c-vid.stab-1.1.1-unstable-2025-08-21 /nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev /nix/store/vn7srx3hhysgwifmdpsgfvjsz3q909mn-ladspa-sdk-1.15 /nix/store/5n1dlns0y4cvprc01c11h8l0q3m7iw6q-swh-plugins-0.4.17 ←/nix/store/5f0nxzggzzqlfyn0gfcj83sna1igmsl3-qtbase-5.15.18-dev←← ←←/nix/store/8gj21dxhygyj86kws2xzy4316s4r3dw4-qtsvg-5.15.18-dev←←  ←←/nix/store/r5rj8kvkhck5n10dvsqdnxapih78l222-libarchive-3.8.2-dev←← ←/nix/store/zrk9hppfabwygs5nmqcwn9xmlw93zbj3-sdl2-compat-2.32.58-dev /nix/store/sbhg4bnrg0l22936dbwrnl33vzd3kcmf-libx11-1.8.12-dev
      ''
          cmakeFlags=''
          -DCMAKE_SKIP_BUILD_RPATH=ON -DMOD_OPENCV=ON ←-DMOD_QT=ON←← ←-DMOD_QT6=OFF← ←←-DMOD_GLAXNIMATE=ON←
      ''
          nativeBuildInputs=''
          /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2 /nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2 /nix/store/rwj0jbi98wrrg4c4k8a5s63cp8r7s8a9-which-2.23 /nix/store/6l9mndwn2z52njn5shabyqc3jr3bxmla-make-shell-wrapper-hook← ←←/nix/store/whpyahspx9h561lhvydppwf1hk08j8rs-wrap-qt5-apps-hook←
      ''
          preFixup=''
          wrapProgram $out/bin/melt \
            --prefix FREI0R_PATH : /nix/store/0ckm9xcxc5az3zabvsm70w7bfp17a8n9-frei0r-plugins-2.5.0/lib/frei0r-1 \
            --prefix LADSPA_PATH : /nix/store/5n1dlns0y4cvprc01c11h8l0q3m7iw6q-swh-plugins-0.4.17/lib/ladspa \←
            ←←${qtWrapperArgs[@]}←←

          ←→


          →
      ''
    • Skipping environment comparison
  • Skipping environment comparison
• Input derivations differ but have already been compared
    krita-unwrapped-5.2.14
    mlt-7.34.1
• Skipping environment comparison
```
nix-diff screenshot

https://github.com/user-attachments/assets/ddffd250-03d8-403d-b814-b298b9c2a0fd

Using mlt from `libsForQt5` seems to fix it
