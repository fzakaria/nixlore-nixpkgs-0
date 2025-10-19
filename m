From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcava: 0.10.4 -> 0.10.6
Date: Sun, 19 Oct 2025 19:23:49 +0000
Message-ID: <452468.c3419896200@nixpkgs.nixlore.dev>
In-Reply-To: <452468@nixpkgs.nixlore.dev>
References: <452468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452468#issuecomment-3419896200
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452468`
Commit: `d37ee6e262a53eee2b813d1a6d2ede457d82995a`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- astal.cava
- hyprpanel
- waybar

  :white_check_mark: 1 package built:

- libcava

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- astal.cava
- hyprpanel
- waybar

  :white_check_mark: 1 package built:

- libcava

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- libcava

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- libcava

---

Error logs: `x86_64-linux`

astal.cava
<pre>Found ninja-1.13.1 at /nix/store/kkk2nf522g9yi9xk7848sav0ji2jzhcv-ninja-1.13.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j12
[1/5] Compiling C object libastal-cava.so.0.1.0.p/cava.c.o
FAILED: [code=1] libastal-cava.so.0.1.0.p/cava.c.o
gcc -Ilibastal-cava.so.0.1.0.p -I. -I.. -I/nix/store/lp70a3fms2d1myir800dwhdyxnc0cfgg-glib-2.84.4-dev/include -I/nix/store/lp70a3fms2d1myir800dwhdyxnc0cfgg-glib-2.84.4-dev/include/glib-2.0 -I/nix/store/zqzyq9l84rfh3nv7cckh4q8ikl180h39-glib-2.84.4/lib/glib-2.0/include -I/nix/store/fha16md1hk51qx7lxzmnk152l7xp0zzl-libcava-0.10.6/include/cava -I/nix/store/fha16md1hk51qx7lxzmnk152l7xp0zzl-libcava-0.10.6/include/cava/input -I/nix/store/fha16md1hk51qx7lxzmnk152l7xp0zzl-libcava-0.10.6/include/cava/output -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -std=gnu11 -Wno-pedantic -Wno-unused-parameter -fPIC -MD -MQ libastal-cava.so.0.1.0.p/cava.c.o -MF libastal-cava.so.0.1.0.p/cava.c.o.d -o libastal-cava.so.0.1.0.p/cava.c.o -c ../cava.c
../cava.c: In function &#x27;astal_cava_cava_start&#x27;:
../cava.c:254:69: error: passing argument 4 of &#x27;audio_raw_init&#x27; from incompatible pointer type [-Wincompatible-pointer-types]
  254 |     audio_raw_init(&amp;priv-&gt;audio_data, &amp;priv-&gt;audio_raw, &amp;priv-&gt;cfg, &amp;priv-&gt;plan);
      |                                                                     ^~~~~~~~~~~
      |                                                                     |
      |                                                                     struct cava_plan *
In file included from /nix/store/fha16md1hk51qx7lxzmnk152l7xp0zzl-libcava-0.10.6/include/cava/common.h:6,
                 from ../cava.c:1:
/nix/store/fha16md1hk51qx7lxzmnk152l7xp0zzl-libcava-0.10.6/include/cava/output/common.h:49:39: note: expected &#x27;struct cava_plan **&#x27; but argument is of type &#x27;struct cava_plan *&#x27;
   49 |                    struct cava_plan **plan);
      |                    ~~~~~~~~~~~~~~~~~~~^~~~
ninja: build stopped: subcommand failed.</pre>

waybar
<pre>   94 |   audio_raw_init(&amp;audio_data_, &amp;audio_raw_, &amp;prm_, plan_);
      |                                                    ^~~~~
      |                                                    |
      |                                                    cava::cava_plan*
In file included from ../subprojects/cava-0.10.4/include/cava/common.h:6:
../subprojects/cava-0.10.4/include/cava/output/common.h:49:39: note:   initializing argument 4 of &#x27;int cava::audio_raw_init(audio_data*, audio_raw*, config_params*, cava_plan**)&#x27;
   49 |                    struct cava_plan **plan);
      |                    ~~~~~~~~~~~~~~~~~~~^~~~
[209/237] Generating waybar-privacy.5 with a custom command (wrapped by meson to capture output, to feed input)
[210/237] Generating waybar-upower.5 with a custom command (wrapped by meson to capture output, to feed input)
[211/237] Generating waybar-mpris.5 with a custom command (wrapped by meson to capture output, to feed input)
[212/237] Generating waybar-pulseaudio.5 with a custom command (wrapped by meson to capture output, to feed input)
[213/237] Compiling C++ object test/hyprland/hyprland_test.p/.._main.cpp.o
[214/237] Compiling C++ object waybar.p/src_modules_gps.cpp.o
[215/237] Compiling C++ object test/hyprland/hyprland_test.p/backend.cpp.o
[216/237] Compiling C++ object test/utils/utils_test.p/date.cpp.o
[217/237] Compiling C++ object test/utils/utils_test.p/.._.._src_util_css_reload_helper.cpp.o
[218/237] Compiling C++ object test/hyprland/hyprland_test.p/.._.._src_modules_hyprland_backend.cpp.o
[219/237] Compiling C++ object waybar.p/src_modules_clock.cpp.o
ninja: build stopped: subcommand failed.</pre>

---

Error logs: `aarch64-linux`

astal.cava
<pre>Found ninja-1.13.1 at /nix/store/z91ksp3g0pi1qiir352adxqicygwcfw0-ninja-1.13.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: -j20
[1/5] Compiling C object libastal-cava.so.0.1.0.p/cava.c.o
FAILED: [code=1] libastal-cava.so.0.1.0.p/cava.c.o
gcc -Ilibastal-cava.so.0.1.0.p -I. -I.. -I/nix/store/dc3xngg7mn5g69169aszyq9phq10nj33-glib-2.84.4-dev/include -I/nix/store/dc3xngg7mn5g69169aszyq9phq10nj33-glib-2.84.4-dev/include/glib-2.0 -I/nix/store/v607mxas1a0l615b3x5rcw864x1729ah-glib-2.84.4/lib/glib-2.0/include -I/nix/store/sa867j3dd8n3kvkfvi9kl3hmaj5c78lc-libcava-0.10.6/include/cava -I/nix/store/sa867j3dd8n3kvkfvi9kl3hmaj5c78lc-libcava-0.10.6/include/cava/input -I/nix/store/sa867j3dd8n3kvkfvi9kl3hmaj5c78lc-libcava-0.10.6/include/cava/output -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -std=gnu11 -Wno-pedantic -Wno-unused-parameter -fPIC -MD -MQ libastal-cava.so.0.1.0.p/cava.c.o -MF libastal-cava.so.0.1.0.p/cava.c.o.d -o libastal-cava.so.0.1.0.p/cava.c.o -c ../cava.c
../cava.c: In function &#x27;astal_cava_cava_start&#x27;:
../cava.c:254:69: error: passing argument 4 of &#x27;audio_raw_init&#x27; from incompatible pointer type [-Wincompatible-pointer-types]
  254 |     audio_raw_init(&amp;priv-&gt;audio_data, &amp;priv-&gt;audio_raw, &amp;priv-&gt;cfg, &amp;priv-&gt;plan);
      |                                                                     ^~~~~~~~~~~
      |                                                                     |
      |                                                                     struct cava_plan *
In file included from /nix/store/sa867j3dd8n3kvkfvi9kl3hmaj5c78lc-libcava-0.10.6/include/cava/common.h:6,
                 from ../cava.c:1:
/nix/store/sa867j3dd8n3kvkfvi9kl3hmaj5c78lc-libcava-0.10.6/include/cava/output/common.h:49:39: note: expected &#x27;struct cava_plan **&#x27; but argument is of type &#x27;struct cava_plan *&#x27;
   49 |                    struct cava_plan **plan);
      |                    ~~~~~~~~~~~~~~~~~~~^~~~
ninja: build stopped: subcommand failed.</pre>

waybar
<pre>../subprojects/cava-0.10.4/include/cava/config.h:140:6: note: declared here
  140 | bool load_config(char configPath[PATH_MAX], struct config_params *p, bool colorsOnly,
      |      ^~~~~~~~~~~
../src/modules/cava.cpp:94:52: error: cannot convert &#x27;cava::cava_plan*&#x27; to &#x27;cava::cava_plan**&#x27;
   94 |   audio_raw_init(&amp;audio_data_, &amp;audio_raw_, &amp;prm_, plan_);
      |                                                    ^~~~~
      |                                                    |
      |                                                    cava::cava_plan*
In file included from ../subprojects/cava-0.10.4/include/cava/common.h:6:
../subprojects/cava-0.10.4/include/cava/output/common.h:49:39: note:   initializing argument 4 of &#x27;int cava::audio_raw_init(audio_data*, audio_raw*, config_params*, cava_plan**)&#x27;
   49 |                    struct cava_plan **plan);
      |                    ~~~~~~~~~~~~~~~~~~~^~~~
[229/237] Compiling C++ object waybar.p/src_modules_keyboard_state.cpp.o
[230/237] Compiling C++ object test/hyprland/hyprland_test.p/backend.cpp.o
[231/237] Compiling C++ object waybar.p/src_modules_sni_item.cpp.o
[232/237] Compiling C++ object waybar.p/src_modules_mpd_mpd.cpp.o
[233/237] Compiling C++ object waybar.p/src_modules_gps.cpp.o
[234/237] Compiling C++ object test/hyprland/hyprland_test.p/.._.._src_modules_hyprland_backend.cpp.o
[235/237] Compiling C++ object waybar.p/src_modules_clock.cpp.o
ninja: build stopped: subcommand failed.</pre>
