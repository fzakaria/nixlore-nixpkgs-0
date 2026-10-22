From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Cosmic stable 1.11.0
Date: Thu, 22 Oct 2026 02:36:17 +0000
Message-ID: <577012.c6331315472@nixpkgs.nixlore.dev>
In-Reply-To: <577012@nixpkgs.nixlore.dev>
References: <577012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577012#issuecomment-6331315472
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577012 --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic-autologin-noxwayland`
Commit: `5b28cd82dda00d6a377975ebed486dc15f50837c`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- cosmic-comp
- nixosTests.cosmic-autologin-noxwayland
- nixosTests.cosmic
- nixosTests.cosmic-autologin
- nixosTests.cosmic-noxwayland

  ✅ 50 packages built:

- cosmic-applets
- cosmic-edit
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-external-monitor-brightness
- cosmic-bg
- cosmic-ext-applet-minimon
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-weather
- cosmic-ext-applet-workspace-icons
- cosmic-ext-tweaks
- cosmic-files
- cosmic-app-library
- cosmic-icons
- cosmic-idle
- cosmic-initial-setup
- cosmic-design-demo
- cosmic-monitor
- cosmic-notifications
- cosmic-ext-calculator
- cosmic-osk
- cosmic-launcher
- cosmic-osd
- cosmic-randr
- cosmic-reader
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- android-mic
- cosmic-sound-theme
- cosmic-panel
- cosmic-term
- cosmic-viewer
- cosmic-wallpapers
- cosmic-workspaces-epoch
- enroll
- examine
- forecast
- libcosmicAppHook
- miro
- cosmic-ext-applet-mare-player
- cosmic-greeter
- cosmic-settings-daemon
- cosmic-store
- oboete
- open-scq30
- quick-webapps
- tasks
- xdg-desktop-portal-cosmic
- cosmic-player

---

cosmic-comp
<pre>   |
74 | crate::utils::id_gen!(next_workspace_id, WORKSPACE_ID, WORKSPACE_IDS);
   | --------------------------------------------------------------------- in this macro invocation
   |
   = note: this warning originates in the macro `crate::utils::id_gen` (in Nightly builds, run with -Z macro-backtrace for more info)
help: replace the use of the deprecated method
   |
17 -                 let new_id = $id_name.fetch_update(
17 +                 let new_id = $id_name.try_update(
   |

warning: `cosmic-comp` (lib) generated 7 warnings (run `cargo fix --lib -p cosmic-comp` to apply 7 suggestions)

thread &#x27;main&#x27; (9799) panicked at cargo-auditable/src/rustc_wrapper.rs:35:10:
rustc was terminated by a deadly signal
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `cosmic-comp` (bin &quot;cosmic-comp&quot;)

Caused by:
  process didn&#x27;t exit successfully: `/nix/store/fd7yrr5i1kp3zb7qaiqdldl2c5kgg2kk-cargo-auditable-0.7.6/bin/cargo-auditable rustc --crate-name cosmic_comp --edition=2024 src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=3 -C lto=fat --cfg &#x27;feature=&quot;default&quot;&#x27; --cfg &#x27;feature=&quot;libsystemd&quot;&#x27; --cfg &#x27;feature=&quot;logind&quot;&#x27; --cfg &#x27;feature=&quot;logind-zbus&quot;&#x27; --cfg &#x27;feature=&quot;systemd&quot;&#x27; --cfg &#x27;feature=&quot;tracing-journald&quot;&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;debug&quot;, &quot;default&quot;, &quot;egui&quot;, &quot;egui_plot&quot;, &quot;libsystemd&quot;, &quot;logind&quot;, &quot;logind-zbus&quot;, &quot;profile-with-tracy&quot;, &quot;profile-with-tracy-gpu&quot;, &quot;smithay-egui&quot;, &quot;systemd&quot;, &quot;tracing-journald&quot;))&#x27; -C metadata=0822ca60af1c97e0 -C extra-filename=-1d66bf8dea2e67e5 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern anyhow=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libanyhow-9755ab1f266cfbed.rlib --extern bitflags=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbitflags-f75ba239953a8435.rlib --extern calloop=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcalloop-6de302e8579b9227.rlib --extern clap_lex=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libclap_lex-bb9b5163b2823f09.rlib --extern cosmic_comp=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_comp-cd24503a03bc6256.rlib --extern cosmic_comp_config=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_comp_config-405c800dae3c2fda.rlib --extern cosmic_config=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_config-95771b38170293b9.rlib --extern cosmic_protocols=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_protocols-4a63d1b7f02e1d02.rlib --extern cosmic_settings_config=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_settings_config-4fb316ae34db0aab.rlib --extern cosmic_settings_daemon_config=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_settings_daemon_config-52728b4e65c4405d.rlib --extern cosmic_text=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_text-8cceea996148b90a.rlib --extern futures_executor=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfutures_executor-5e4b786478bcfefc.rlib --extern futures_util=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfutures_util-e89178d728129a07.rlib --extern glam=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libglam-b7825ff1d803d6bb.rlib --extern i18n_embed=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libi18n_embed-08fea134f9daa529.rlib --extern i18n_embed_fl=/build/source/target/release/deps/libi18n_embed_fl-fbc98553bf46dcd0.so --extern iced_graphics=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libiced_graphics-b9b51990b50a86a9.rlib --extern iced_tiny_skia=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libiced_tiny_skia-05755bdde9cddb0e.rlib --extern id_tree=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libid_tree-08c580b4dd1339d5.rlib --extern indexmap=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libindexmap-cdd0d35b7e9fd10f.rlib --extern jiff=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libjiff-3ac172ca91b06672.rlib --extern keyframe=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libkeyframe-e9607865651d8d50.rlib --extern cosmic=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic-6495c23cce659b18.rlib --extern libdisplay_info=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblibdisplay_info-0f68b4f5c73247fe.rlib --extern libsystemd=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblibsystemd-37094a6ae2964579.rlib --extern log_panics=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblog_panics-d2fa91f3b5eef744.rlib --extern logind_zbus=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblogind_zbus-226182c4f0af1463.rlib --extern ordered_float=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libordered_float-0c31bdfb30c36da7.rlib --extern parking_lot=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libparking_lot-6b123f8283a715a0.rlib --extern png=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpng-aec29abc54feaa0d.rlib --extern profiling=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libprofiling-effbb78d576358b7.rlib --extern rand=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librand-3c64db2021117e43.rlib --extern regex=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libregex-738654c5fbdff8ee.rlib --extern resvg=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libresvg-5605cc78cbf98bbf.rlib --extern ron=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libron-259d4429b470a41d.rlib --extern rust_embed=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librust_embed-683142b2a264add0.rlib --extern rustix=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librustix-0e745941a6c16992.rlib --extern sanitize_filename=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsanitize_filename-b0a0a7a239f88aea.rlib --extern serde=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde-4f040836b2f23a89.rlib --extern serde_json=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde_json-9443d028df6f7c4e.rlib --extern smallvec=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsmallvec-1f7985671b88b386.rlib --extern smithay=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsmithay-604ac6a77d22825c.rlib --extern thiserror=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libthiserror-0cfb70e7245e82d1.rlib --extern tiny_skia=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtiny_skia-c0e2230d3e1336e4.rlib --extern tracing=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtracing-57f5ae0b76e80030.rlib --extern tracing_journald=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtracing_journald-19ab91e813dc882c.rlib --extern tracing_subscriber=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtracing_subscriber-f815387df042aa28.rlib --extern tracy_client=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtracy_client-2138669a3702fba2.rlib --extern wayland_backend=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_backend-0aed4f2d54f6147c.rlib --extern wayland_scanner=/build/source/target/release/deps/libwayland_scanner-734b19d13c25e509.so --extern xcursor=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libxcursor-7f7370995cb99159.rlib --extern xdg=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libxdg-80eed8b27c1b7320.rlib --extern xdg_user=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libxdg_user-cdc48385efe0ce1e.rlib --extern xkbcommon=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libxkbcommon-567568267a7cbb87.rlib --extern zbus=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libzbus-1af46a9daff6da39.rlib -Cforce-frame-pointers=yes -C link-arg=-Wl,--push-state,--no-as-needed -C link-arg=-lEGL -C link-arg=-lxkbcommon -C link-arg=-lX11 -C link-arg=-lX11-xcb -C link-arg=-lXcursor -C link-arg=-lXi -C link-arg=-lxcb -C link-arg=-lwayland-client -C link-arg=-lwayland-egl -C link-arg=-lvulkan -C link-arg=-Wl,--pop-state -L native=/nix/store/cgzr5afjdbx30j7g44z2h92i8h3828k2-systemd-minimal-libs-262/lib -L native=/nix/store/pzawsnc9zf2lg3hjkdy5gnlhglh0mgvc-libdisplay-info-0.3.0/lib -L native=/nix/store/b1l7xgbsd30sxxyg4ky013j2y4m4xrww-mesa-libgbm-26.1.3/lib -L native=/nix/store/b1l7xgbsd30sxxyg4ky013j2y4m4xrww-mesa-libgbm-26.1.3/lib -L native=/nix/store/kchlliw1gc93fk9lm44jimh7dqdl4g9b-seatd-0.9.3/lib` (exit status: 101)</pre>
