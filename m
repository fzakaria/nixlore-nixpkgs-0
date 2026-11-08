From: "Aditya Krishnan" <aditya.krishnan005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] screenguard: init at 1.1.2
Date: Sun, 08 Nov 2026 04:17:49 +0000
Message-ID: <584824.patch.b56198a8e79b@nixpkgs.nixlore.dev>
In-Reply-To: <584824@nixpkgs.nixlore.dev>
References: <584824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584824/commits/b56198a8e79b48fdbc565b2dfa6d6ad168df7fe8
X-GitHub-Login: adityakrishnan005-a11y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screenguard/git-hashes.json   |   2 +
 pkgs/by-name/sc/screenguard/package.nix       | 119 +++++
 pkgs/by-name/sc/screenguard/pubspec.lock.json | 436 ++++++++++++++++++
 3 files changed, 557 insertions(+)
 create mode 100644 pkgs/by-name/sc/screenguard/git-hashes.json
 create mode 100644 pkgs/by-name/sc/screenguard/package.nix
 create mode 100644 pkgs/by-name/sc/screenguard/pubspec.lock.json

diff --git a/pkgs/by-name/sc/screenguard/git-hashes.json b/pkgs/by-name/sc/screenguard/git-hashes.json
new file mode 100644
index 000000000000..311847daa5a0
--- /dev/null
+++ b/pkgs/by-name/sc/screenguard/git-hashes.json
@@ -0,0 +1,2 @@
+{}
+
diff --git a/pkgs/by-name/sc/screenguard/package.nix b/pkgs/by-name/sc/screenguard/package.nix
new file mode 100644
index 000000000000..6cc60cacc110
--- /dev/null
+++ b/pkgs/by-name/sc/screenguard/package.nix
@@ -0,0 +1,119 @@
+# Modeled on Saber (pkgs/by-name/sa/saber/package.nix), the canonical
+# packaged Flutter desktop app in nixpkgs. Every mechanic verified against
+# master sources:
+#   * postBuild IS a real hook: build-flutter-application.nix's linux
+#     buildPhase ends in `runHook postBuild` (after `flutter build linux`).
+#   * the linux installPhase moves the bundle to $out/app/$pname and
+#     auto-symlinks every top-level executable into $out/bin — do NOT
+#     create those symlinks manually (they collide).
+#   * dartFixupHook wraps $out/bin/* with LD_LIBRARY_PATH from
+#     `runtimeDependencies` plus `extraWrapProgramArgs` — helper tools the
+#     daemon shells out to therefore belong on PATH via extraWrapProgramArgs,
+#     NOT in runtimeDependencies (which lib.getLib-maps to lib dirs).
+{
+  lib,
+  flutter344,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  gtk3,
+  glib, # gio/gio.h for src/notify.c (headers via pkg-config)
+  at-spi2-core,
+  xdotool,
+  xprop,
+  xprintidle,
+  python3,
+}:
+
+let
+  version = "1.1.2";
+
+  pyWithPyatspi = python3.withPackages (ps: [ ps.pyatspi ]); # verified attr: python3Packages.pyatspi
+
+  src = fetchFromGitHub {
+    owner = "adityakrishnan005-a11y";
+    repo = "ScreenGuard";
+    tag = "v${version}";
+    # Hash of the *source tree* at the tag (NOT the release bundle tarball).
+    # Refresh with:
+    #   curl -sL https://github.com/adityakrishnan005-a11y/ScreenGuard/archive/refs/tags/v1.1.2.tar.gz -o t.tgz
+    #   python3 tools/github-nar-hash.py t.tgz
+    # (calibrated byte-for-byte against Nix's fetcher; see tool docstring)
+    hash = "sha256-EwZX80LSUa1v84dAyjFdJpLEXqvi/m49tPbL2xQY/9Y=";
+  };
+in
+# flutter344 — same pin Saber ships today. Newer Flutters exist in the trunk
+# (versions/: 3_29..3_47) but Saber deliberately stays on 344 for the linux
+# build; revisit at PR time only if ofBorg forces it.
+flutter344.buildFlutterApplication {
+  pname = "screenguard";
+  inherit version src;
+
+  gitHashes = lib.importJSON ./git-hashes.json;
+  pubspecLock = lib.importJSON ./pubspec.lock.json;
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [
+    gtk3
+    glib
+    at-spi2-core
+  ];
+
+  # The daemon/helpers exec xdotool, xprop, xprintidle and python (pyatspi)
+  # by name — make sure the wrapped $out/bin entries can find them.
+  extraWrapProgramArgs =
+    "--prefix PATH : ${lib.makeBinPath [ xdotool xprop xprintidle pyWithPyatspi ]}";
+
+  # Runs after `flutter build linux`, before the bundle is moved to
+  # $out/app/screenguard — perfect place to merge the C helpers and the
+  # standalone daemon into the bundle (the hook then symlinks them into
+  # $out/bin for us).
+  #
+  # The daemon is NOT part of the flutter build (see tools/build-tarball.sh:
+  # `dart compile exe bin/daemon.dart`); it only needs a plain AOT dart exe.
+  # dontDartBuild skips the stock compile hook, but dartConfigHook still
+  # assembled .dart_tool/package_config.json from pub2nix's linked store
+  # sources, so package:screenguard/* resolve offline. `dart` on PATH is the
+  # flutter SDK's dart (buildAppWith overrides buildDartApplication's dart).
+  postBuild = ''
+    dart compile exe bin/daemon.dart -o build/linux/x64/release/bundle/screenguard-daemon
+
+    cc src/watchdog.c -O2 -o build/linux/x64/release/bundle/screenguard-watchdog
+    cc src/killer.c  -O2 -o build/linux/x64/release/bundle/screenguard-killer
+    cc src/notify.c  -O2 $(pkg-config --cflags --libs gio-2.0) \
+        -o build/linux/x64/release/bundle/screenguard-notify
+  '';
+
+  postInstall = ''
+    install -Dm0644 linux/screenguard.desktop $out/share/applications/screenguard.desktop
+    install -Dm0644 packaging/org.screenguard.ScreenGuard.appdata.xml -t $out/share/metainfo
+    install -Dm0644 assets/icons/scalable/screenguard.svg $out/share/icons/hicolor/scalable/apps/screenguard.svg
+    install -Dm0644 assets/icons/256x256/screenguard.png $out/share/icons/hicolor/256x256/apps/screenguard.png
+
+    # systemd user service + preset (systemd.packages picks these from
+    # $out/lib/systemd). ExecStart must point at our OWN wrapper, /usr/bin
+    # does not exist on NixOS.
+    install -Dm0644 linux/screenguard.service $out/lib/systemd/user/screenguard.service
+    install -Dm0644 linux/50-screenguard.preset $out/lib/systemd/user-preset/50-screenguard.preset
+    substituteInPlace $out/lib/systemd/user/screenguard.service \
+      --replace-raw "ExecStart=/usr/bin/screenguard-daemon" "ExecStart=$out/bin/screenguard-daemon"
+
+    # Helper script imported by the daemon (invoked with python3, which the
+    # wrappers put on PATH with pyatspi available)
+    install -Dm0644 bin/active_window_helper.py $out/app/screenguard/active_window_helper.py
+    install -Dm0644 tools/enable_fedora_a11y.sh $out/share/screenguard/enable_fedora_a11y.sh
+    install -Dm0644 tools/migrate.sh $out/share/screenguard/migrate.sh
+  '';
+
+  meta = {
+    description = "Digital Wellbeing for Linux — screen time tracking, daily app limits & focus mode";
+    homepage = "https://github.com/adityakrishnan005-a11y/ScreenGuard";
+    mainProgram = "screenguard";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ adityakrishnan005-a11y ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/sc/screenguard/pubspec.lock.json b/pkgs/by-name/sc/screenguard/pubspec.lock.json
new file mode 100644
index 000000000000..10f54206c329
--- /dev/null
+++ b/pkgs/by-name/sc/screenguard/pubspec.lock.json
@@ -0,0 +1,436 @@
+{
+  "packages": {
+    "args": {
+      "dependency": "transitive",
+      "description": {
+        "name": "args",
+        "sha256": "d0481093c50b1da8910eb0bb301626d4d8eb7284aa739614d2b394ee09e3ea04",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.7.0"
+    },
+    "async": {
+      "dependency": "transitive",
+      "description": {
+        "name": "async",
+        "sha256": "e2eb0491ba5ddb6177742d2da23904574082139b07c1e33b8503b9f46f3e1a37",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.13.1"
+    },
+    "boolean_selector": {
+      "dependency": "transitive",
+      "description": {
+        "name": "boolean_selector",
+        "sha256": "8aab1771e1243a5063b8b0ff68042d67334e3feab9e95b9490f9a6ebf73b42ea",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.2"
+    },
+    "characters": {
+      "dependency": "transitive",
+      "description": {
+        "name": "characters",
+        "sha256": "faf38497bda5ead2a8c7615f4f7939df04333478bf32e4173fcb06d428b5716b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.1"
+    },
+    "clock": {
+      "dependency": "transitive",
+      "description": {
+        "name": "clock",
+        "sha256": "fddb70d9b5277016c77a80201021d40a2247104d9f4aa7bab7157b7e3f05b84b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.2"
+    },
+    "collection": {
+      "dependency": "transitive",
+      "description": {
+        "name": "collection",
+        "sha256": "2f5709ae4d3d59dd8f7cd309b4e023046b57d8a6c82130785d2b0e5868084e76",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.19.1"
+    },
+    "equatable": {
+      "dependency": "transitive",
+      "description": {
+        "name": "equatable",
+        "sha256": "3bce007a596ff8b3119c45d68aaef631272537c03d30e5d4534dd24bf4c5eaa2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.0"
+    },
+    "fake_async": {
+      "dependency": "transitive",
+      "description": {
+        "name": "fake_async",
+        "sha256": "5368f224a74523e8d2e7399ea1638b37aecfca824a3cc4dfdf77bf1fa905ac44",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.3"
+    },
+    "ffi": {
+      "dependency": "transitive",
+      "description": {
+        "name": "ffi",
+        "sha256": "6d7fd89431262d8f3125e81b50d3847a091d846eafcd4fdb88dd06f36d705a45",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.2.0"
+    },
+    "fl_chart": {
+      "dependency": "direct main",
+      "description": {
+        "name": "fl_chart",
+        "sha256": "00b74ae680df6b1135bdbea00a7d1fc072a9180b7c3f3702e4b19a9943f5ed7d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.66.2"
+    },
+    "flutter": {
+      "dependency": "direct main",
+      "description": "flutter",
+      "source": "sdk",
+      "version": "0.0.0"
+    },
+    "flutter_lints": {
+      "dependency": "direct dev",
+      "description": {
+        "name": "flutter_lints",
+        "sha256": "9e8c3858111da373efc5aa341de011d9bd23e2c5c5e0c62bccf32438e192d7b1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.0.2"
+    },
+    "flutter_svg": {
+      "dependency": "direct main",
+      "description": {
+        "name": "flutter_svg",
+        "sha256": "35882981abcbfb8c15b286f0cd690ff25bac12d95eff3e25ee207f37d4c42e7f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.3.0"
+    },
+    "flutter_test": {
+      "dependency": "direct dev",
+      "description": "flutter",
+      "source": "sdk",
+      "version": "0.0.0"
+    },
+    "http": {
+      "dependency": "transitive",
+      "description": {
+        "name": "http",
+        "sha256": "87721a4a50b19c7f1d49001e51409bddc46303966ce89a65af4f4e6004896412",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.6.0"
+    },
+    "http_parser": {
+      "dependency": "transitive",
+      "description": {
+        "name": "http_parser",
+        "sha256": "178d74305e7866013777bab2c3d8726205dc5a4dd935297175b19a23a2e66571",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.1.2"
+    },
+    "leak_tracker": {
+      "dependency": "transitive",
+      "description": {
+        "name": "leak_tracker",
+        "sha256": "33e2e26bdd85a0112ec15400c8cbffea70d0f9c3407491f672a2fad47915e2de",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "11.0.2"
+    },
+    "leak_tracker_flutter_testing": {
+      "dependency": "transitive",
+      "description": {
+        "name": "leak_tracker_flutter_testing",
+        "sha256": "1dbc140bb5a23c75ea9c4811222756104fbcd1a27173f0c34ca01e16bea473c1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.0.10"
+    },
+    "leak_tracker_testing": {
+      "dependency": "transitive",
+      "description": {
+        "name": "leak_tracker_testing",
+        "sha256": "8d5a2d49f4a66b49744b23b018848400d23e54caf9463f4eb20df3eb8acb2eb1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.0.2"
+    },
+    "lints": {
+      "dependency": "transitive",
+      "description": {
+        "name": "lints",
+        "sha256": "cbf8d4b858bb0134ef3ef87841abdf8d63bfc255c266b7bf6b39daa1085c4290",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.0.0"
+    },
+    "matcher": {
+      "dependency": "transitive",
+      "description": {
+        "name": "matcher",
+        "sha256": "31bd099b47c10cd1aeb55146a2d46ce0277630ecef3f7dae54ad7873f36696cd",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.12.20"
+    },
+    "material_color_utilities": {
+      "dependency": "transitive",
+      "description": {
+        "name": "material_color_utilities",
+        "sha256": "9c337007e82b1889149c82ed242ed1cb24a66044e30979c44912381e9be4c48b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.13.0"
+    },
+    "meta": {
+      "dependency": "transitive",
+      "description": {
+        "name": "meta",
+        "sha256": "c82594181e3312f3d0695fc95aaaf7758d75b8d4ae2bbecf223b9fd5109a059d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.18.3"
+    },
+    "nested": {
+      "dependency": "transitive",
+      "description": {
+        "name": "nested",
+        "sha256": "03bac4c528c64c95c722ec99280375a6f2fc708eec17c7b3f07253b626cd2a20",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.0"
+    },
+    "path": {
+      "dependency": "transitive",
+      "description": {
+        "name": "path",
+        "sha256": "75cca69d1490965be98c73ceaea117e8a04dd21217b37b292c9ddbec0d955bc5",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.9.1"
+    },
+    "path_parsing": {
+      "dependency": "transitive",
+      "description": {
+        "name": "path_parsing",
+        "sha256": "883402936929eac138ee0a45da5b0f2c80f89913e6dc3bf77eb65b84b409c6ca",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.0"
+    },
+    "petitparser": {
+      "dependency": "transitive",
+      "description": {
+        "name": "petitparser",
+        "sha256": "91bd59303e9f769f108f8df05e371341b15d59e995e6806aefab827b58336675",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "7.0.2"
+    },
+    "provider": {
+      "dependency": "direct main",
+      "description": {
+        "name": "provider",
+        "sha256": "4e82183fa20e5ca25703ead7e05de9e4cceed1fbd1eadc1ac3cb6f565a09f272",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "6.1.5+1"
+    },
+    "sky_engine": {
+      "dependency": "transitive",
+      "description": "flutter",
+      "source": "sdk",
+      "version": "0.0.0"
+    },
+    "source_span": {
+      "dependency": "transitive",
+      "description": {
+        "name": "source_span",
+        "sha256": "56a02f1f4cd1a2d96303c0144c93bd6d909eea6bee6bf5a0e0b685edbd4c47ab",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.10.2"
+    },
+    "sqlite3": {
+      "dependency": "direct main",
+      "description": {
+        "name": "sqlite3",
+        "sha256": "3145bd74dcdb4fd6f5c6dda4d4e4490a8087d7f286a14dee5d37087290f0f8a2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.9.4"
+    },
+    "stack_trace": {
+      "dependency": "transitive",
+      "description": {
+        "name": "stack_trace",
+        "sha256": "8b27215b45d22309b5cddda1aa2b19bdfec9df0e765f2de506401c071d38d1b1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.12.1"
+    },
+    "stream_channel": {
+      "dependency": "transitive",
+      "description": {
+        "name": "stream_channel",
+        "sha256": "969e04c80b8bcdf826f8f16579c7b14d780458bd97f56d107d3950fdbeef059d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.4"
+    },
+    "string_scanner": {
+      "dependency": "transitive",
+      "description": {
+        "name": "string_scanner",
+        "sha256": "921cd31725b72fe181906c6a94d987c78e3b98c2e205b397ea399d4054872b43",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.1"
+    },
+    "term_glyph": {
+      "dependency": "transitive",
+      "description": {
+        "name": "term_glyph",
+        "sha256": "7f554798625ea768a7518313e58f83891c7f5024f88e46e7182a4558850a4b8e",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.2"
+    },
+    "test_api": {
+      "dependency": "transitive",
+      "description": {
+        "name": "test_api",
+        "sha256": "2a122cbe059f8b610d3a5415f42e255b6c17b1f21eee1d960f31080237fb4f11",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.7.12"
+    },
+    "typed_data": {
+      "dependency": "transitive",
+      "description": {
+        "name": "typed_data",
+        "sha256": "f9049c039ebfeb4cf7a7104a675823cd72dba8297f264b6637062516699fa006",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.0"
+    },
+    "vector_graphics": {
+      "dependency": "transitive",
+      "description": {
+        "name": "vector_graphics",
+        "sha256": "9d0e3b9cb16542ad660daee871e726a10d13a93b7b5391677c3160e8f5e83935",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.3"
+    },
+    "vector_graphics_codec": {
+      "dependency": "transitive",
+      "description": {
+        "name": "vector_graphics_codec",
+        "sha256": "99fd9fbd34d9f9a32efd7b6a6aae14125d8237b10403b422a6a6dfeac2806146",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.13"
+    },
+    "vector_graphics_compiler": {
+      "dependency": "transitive",
+      "description": {
+        "name": "vector_graphics_compiler",
+        "sha256": "a8e2c19796144da2f81bcc96dad1bb19c4677b561c452081b97ee737b9faed65",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.2"
+    },
+    "vector_math": {
+      "dependency": "transitive",
+      "description": {
+        "name": "vector_math",
+        "sha256": "1d774bbdf6b72a0b12122fc1560c9c2d2a67db5a4a4cc2bd8a5c990ab20e3188",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.4.0"
+    },
+    "vm_service": {
+      "dependency": "transitive",
+      "description": {
+        "name": "vm_service",
+        "sha256": "0016aef94fc66495ac78af5859181e3f3bf2026bd8eecc72b9565601e19ab360",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "15.2.0"
+    },
+    "web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "web",
+        "sha256": "868d88a33d8a87b18ffc05f9f030ba328ffefba92d6c127917a2ba740f9cfe4a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.1"
+    },
+    "xml": {
+      "dependency": "transitive",
+      "description": {
+        "name": "xml",
+        "sha256": "67f0aff7be013d107995e9b75bf4e7f2c3ef2dfdb2c8e68024bba0a7fd5756a4",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "7.0.1"
+    }
+  },
+  "sdks": {
+    "dart": ">=3.11.0 <4.0.0",
+    "flutter": ">=3.38.0"
+  }
+}
