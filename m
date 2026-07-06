From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-auth: 4.4.17 -> 4.4.24
Date: Mon, 06 Jul 2026 07:03:22 +0000
Message-ID: <538890.patch.39c4eff242e7@nixpkgs.nixlore.dev>
In-Reply-To: <538890@nixpkgs.nixlore.dev>
References: <538890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538890/commits/39c4eff242e7651e917554f4b1f6f141343f87cb
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

- https://github.com/ente/ente/releases/tag/auth-v4.4.24
- https://github.com/ente/ente/releases/tag/auth-v4.4.23
- https://github.com/ente/ente/releases/tag/auth-v4.4.22
---
 pkgs/by-name/en/ente-auth/git-hashes.json     |   22 +-
 pkgs/by-name/en/ente-auth/package.nix         |   24 +-
 pkgs/by-name/en/ente-auth/pubspec.lock.json   | 2762 +++++++++++++----
 .../en/ente-auth/strings.pubspec.lock.json    |  272 --
 pkgs/by-name/en/ente-auth/update.sh           |   10 +-
 5 files changed, 2277 insertions(+), 813 deletions(-)
 delete mode 100644 pkgs/by-name/en/ente-auth/strings.pubspec.lock.json

diff --git a/pkgs/by-name/en/ente-auth/git-hashes.json b/pkgs/by-name/en/ente-auth/git-hashes.json
index 1363dc639893..5ecf1f4d9d35 100644
--- a/pkgs/by-name/en/ente-auth/git-hashes.json
+++ b/pkgs/by-name/en/ente-auth/git-hashes.json
@@ -1,7 +1,21 @@
 {
-  "ente_crypto_dart": "sha256-/Pz9HPyQ6ts/sbqopShRSQCC99seiE5pCK0pR5mNji8=",
-  "fk_user_agent": "sha256-GmuQPohnTi4SVta1FyEErOb7n0Jp6UdLcX/Cf+koJNA=",
-  "flutter_local_authentication": "sha256-r50jr+81ho+7q2PWHLf4VnvNJmhiARZ3s4HUpThCgc0=",
+  "battery_info": "sha256-At1kO01ROFxIUrB+KtoHD/bfmywGNLsKqZ6focA9EkY=",
+  "cast": "sha256-Q+36QRHC4N5RGjzfUznly4uAmx4gidfjCqURogmU/MM=",
+  "computer": "sha256-UkoNcZOsrKiw52zUUjTAZZLyf7w9jInOK8aqZK2ikUo=",
+  "ente_crypto_dart": "sha256-thlqvz5objVPU0Tp5burRV7ZuXgq8Mya5Fpq0A3Hi+U=",
+  "ffmpeg_kit_flutter": "sha256-sryZ9TlUIhNqctXdd9XQcKcol55cTpF37GN6/idCOQQ=",
+  "ffmpeg_kit_flutter_platform_interface": "sha256-sryZ9TlUIhNqctXdd9XQcKcol55cTpF37GN6/idCOQQ=",
+  "flutter_sodium": "sha256-9pUdU+LQLFk1r3KZN/01LwaW/RHiq79Xp5NiYrauufs=",
+  "media_extension": "sha256-+O3mw8/etd8jb657dq+xmvRSLr7oWPovJ/FehhgDDxc=",
+  "mobile_ocr": "sha256-S+BGOmIcZlXwmLPV7B36fGxq0tsHEDvUNaE8jEoZs3k=",
+  "motion_sensors": "sha256-UzYcDQ1iSzOEjCwsCmMm9lttVij0q9UKcBN3pmU4+3s=",
+  "motionphoto": "sha256-uIL8M/xvEVCb5hCfdHpjjEcZL9M8Ogmzy+ri3x2fikM=",
   "move_to_background": "sha256-cLH3vUrPmEtYKlfn2hi6Wl4JQG4dt9aEyTmVCj7zBe0=",
-  "qr_code_scanner": "sha256-g8CUwQVOgEhJO5BZAdsM5bBS485nu7POO8eu8mknga8="
+  "onnxruntime": "sha256-x28fZHdRi0L9z3UB6i3KGfeQApU/7ugGZ/IfxRtuZwg=",
+  "open_mail_app": "sha256-NFHCiTjkjg7/ostCPSmxt9gubo8r/lWD9myFQavqvMk=",
+  "panorama": "sha256-t/Uxh9Z7z02JSfvv78YxVpm4Vst3pnXSsC6L2YpRMzU=",
+  "pretty_qr_code": "sha256-JaPsH157Sb4z9QR5kDxoh7BwOjG+nNvp3tVzHT/QTno=",
+  "receive_sharing_intent": "sha256-8D5ZENARPZ7FGrdIErxOoV3Ao35/XoQ2tleegI42ZUY=",
+  "video_editor": "sha256-ZC+W26HVD5oqS2wq4zU/xo9MyjONHBZuvb9O+A1rTLY=",
+  "video_player_avfoundation": "sha256-HqZyhoqzBkF9Fq112xBBB0GJ03VbR3kFmldlGAol4Mw="
 }
diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index 8e401dad5ba9..7848fb513ed5 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -7,6 +7,9 @@
   copyDesktopItems,
   makeWrapper,
   jdk17_headless,
+  pkg-config,
+  libsodium,
+  mpv,
 }:
 let
   # fetch simple-icons directly to avoid cloning with submodules,
@@ -17,17 +20,17 @@ let
 in
 flutter.buildFlutterApplication rec {
   pname = "ente-auth";
-  version = "4.4.17";
+  version = "4.4.24";
 
   src = fetchFromGitHub {
     owner = "ente";
     repo = "ente";
     sparseCheckout = [ "mobile" ];
     tag = "auth-v${version}";
-    hash = "sha256-qnjOrct70TaaO91QBHcbRIkzLZGH6mbpuLAAKE9k/es=";
+    hash = "sha256-9TEFLkDkknsSfG1IWcQd4ZzuDZotdICwK4qIJ9PXrqM=";
   };
 
-  sourceRoot = "${src.name}/mobile/apps/auth";
+  sourceRoot = "${src.name}/mobile";
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
   gitHashes = lib.importJSON ./git-hashes.json;
@@ -42,7 +45,7 @@ flutter.buildFlutterApplication rec {
       inherit (src) passthru;
       pname = "ente_strings";
       sourceRoot = "${src.name}/mobile/packages/strings";
-      pubspecLock = lib.importJSON ./strings.pubspec.lock.json;
+      pubspecLock = lib.importJSON ./pubspec.lock.json;
 
       buildPhase = ''
         runHook preBuild
@@ -67,6 +70,7 @@ flutter.buildFlutterApplication rec {
     };
 
   postPatch = ''
+    pushd apps/auth
     rmdir assets/simple-icons
     ln -s ${simple-icons} assets/simple-icons
   '';
@@ -74,20 +78,28 @@ flutter.buildFlutterApplication rec {
   nativeBuildInputs = [
     copyDesktopItems
     makeWrapper
+    pkg-config
   ];
 
   buildInputs = [
     libayatana-appindicator
+    libsodium
     # The networking client used by ente-auth (native_dio_adapter)
     # introduces a transitive dependency on Java, which technically
     # is only needed for the Android implementation.
     # Unfortunately, attempts to remove it from the build entirely were
     # unsuccessful.
     jdk17_headless # JDK version used by upstream CI
+    # TODO: I doubt this is needed by ente-auth, seems to be pollution from ente-photos
+    # because of the shared workspace lockfile.
+    mpv
   ];
 
-  # https://github.com/juliansteenbakker/flutter_secure_storage/issues/965
-  env.CXXFLAGS = toString [ "-Wno-deprecated-literal-operator" ];
+  env = {
+    LIBSODIUM_USE_PKGCONFIG = "1";
+    # https://github.com/juliansteenbakker/flutter_secure_storage/issues/965
+    CXXFLAGS = toString [ "-Wno-deprecated-literal-operator" ];
+  };
 
   flutterBuildFlags = [
     # Disable update notifications and auto-update functionality
diff --git a/pkgs/by-name/en/ente-auth/pubspec.lock.json b/pkgs/by-name/en/ente-auth/pubspec.lock.json
index ed5917dd813d..b15228344e6f 100644
--- a/pkgs/by-name/en/ente-auth/pubspec.lock.json
+++ b/pkgs/by-name/en/ente-auth/pubspec.lock.json
@@ -4,31 +4,71 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "da0d9209ca76bde579f2da330aeb9df62b6319c834fa7baae052021b0462401f",
+        "sha256": "c209688d9f5a5f26b2fb47a188131a6fb9e876ae9e47af3737c0b4f58a93470d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "85.0.0"
+      "version": "91.0.0"
+    },
+    "_flutterfire_internals": {
+      "dependency": "transitive",
+      "description": {
+        "name": "_flutterfire_internals",
+        "sha256": "a5788040810bd84400bc209913fbc40f388cded7cdf95ee2f5d2bff7e38d5241",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.58"
     },
     "adaptive_theme": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "adaptive_theme",
-        "sha256": "caa49b4c73b681bf12a641dff77aa1383262a00cf38b9d1a25b180e275ba5ab9",
+        "sha256": "5caccff82e40ef6d3ebb28caaa091ab1865b0e35bd2ab2ddccf49cd336331012",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.7.0"
+      "version": "3.7.2"
     },
     "analyzer": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer",
-        "sha256": "de617bfdc64f3d8b00835ec2957441ceca0a29cdf7881f7ab231bc14f71159c0",
+        "sha256": "f51c8499b35f9b26820cfe914828a6a98a94efd5cc78b37bb7d03debae3a1d08",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "8.4.1"
+    },
+    "android_intent_plus": {
+      "dependency": "transitive",
+      "description": {
+        "name": "android_intent_plus",
+        "sha256": "dfc1fd3a577205ae8f11e990fb4ece8c90cceabbee56fcf48e463ecf0bd6aae3",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.3.0"
+    },
+    "animated_stack_widget": {
+      "dependency": "transitive",
+      "description": {
+        "name": "animated_stack_widget",
+        "sha256": "ce4788dd158768c9d4388354b6fb72600b78e041a37afc4c279c63ecafcb9408",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.4"
+    },
+    "ansi_styles": {
+      "dependency": "transitive",
+      "description": {
+        "name": "ansi_styles",
+        "sha256": "9c656cc12b3c27b17dd982b2cc5c0cfdfbdabd7bc8f3ae5e8542d9867b47ce8a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.5.6"
+      "version": "0.3.2+1"
     },
     "ansicolor": {
       "dependency": "transitive",
@@ -41,14 +81,14 @@
       "version": "2.0.3"
     },
     "app_links": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "app_links",
-        "sha256": "85ed8fc1d25a76475914fff28cc994653bd900bc2c26e4b57a49e097febb54ba",
+        "sha256": "5f88447519add627fe1cbcab4fd1da3d4fed15b9baf29f28b22535c95ecee3e8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.4.0"
+      "version": "6.4.1"
     },
     "app_links_linux": {
       "dependency": "transitive",
@@ -81,14 +121,14 @@
       "version": "1.0.4"
     },
     "archive": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "archive",
-        "sha256": "2fde1607386ab523f7a36bb3e7edb43bd58e6edaf2ffb29d8a6d578b297fdbbd",
+        "sha256": "a96e8b390886ee8abb49b7bd3ac8df6f451c621619f52a26e815fdcf568959ff",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.7"
+      "version": "4.0.9"
     },
     "args": {
       "dependency": "transitive",
@@ -100,18 +140,38 @@
       "source": "hosted",
       "version": "2.7.0"
     },
+    "asn1lib": {
+      "dependency": "transitive",
+      "description": {
+        "name": "asn1lib",
+        "sha256": "9a8f69025044eb466b9b60ef3bc3ac99b4dc6c158ae9c56d25eeccf5bc56d024",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.6.5"
+    },
     "async": {
       "dependency": "transitive",
       "description": {
         "name": "async",
-        "sha256": "758e6d74e971c3e5aceb4110bfd6698efc7f501675bcfe0c775459a8140750eb",
+        "sha256": "e2eb0491ba5ddb6177742d2da23904574082139b07c1e33b8503b9f46f3e1a37",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.13.0"
+      "version": "2.13.1"
+    },
+    "audio_session": {
+      "dependency": "transitive",
+      "description": {
+        "name": "audio_session",
+        "sha256": "8f96a7fecbb718cb093070f868b4cdcb8a9b1053dce342ff8ab2fde10eb9afb7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.2"
     },
     "auto_size_text": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "auto_size_text",
         "sha256": "3f5261cd3fb5f2a9ab4e2fc3fba84fd9fcaac8821f20a1d4e71f557521b22599",
@@ -120,8 +180,18 @@
       "source": "hosted",
       "version": "3.0.0"
     },
+    "barcode": {
+      "dependency": "transitive",
+      "description": {
+        "name": "barcode",
+        "sha256": "7b6729c37e3b7f34233e2318d866e8c48ddb46c1f7ad01ff7bb2a8de1da2b9f4",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.2.9"
+    },
     "base32": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "base32",
         "sha256": "ddad4ebfedf93d4500818ed8e61443b734ffe7cf8a45c668c9b34ef6adde02e2",
@@ -130,8 +200,29 @@
       "source": "hosted",
       "version": "2.1.3"
     },
+    "battery_info": {
+      "dependency": "transitive",
+      "description": {
+        "path": ".",
+        "ref": "95c7a9f0400b968b3bfdc98c8c10a07fb4a62ea2",
+        "resolved-ref": "95c7a9f0400b968b3bfdc98c8c10a07fb4a62ea2",
+        "url": "https://github.com/ente/battery_info"
+      },
+      "source": "git",
+      "version": "1.1.1"
+    },
+    "bidi": {
+      "dependency": "transitive",
+      "description": {
+        "name": "bidi",
+        "sha256": "77f475165e94b261745cf1032c751e2032b8ed92ccb2bf5716036db79320637d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.13"
+    },
     "bip39": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "bip39",
         "sha256": "de1ee27ebe7d96b84bb3a04a4132a0a3007dcdd5ad27dd14aa87a29d97c45edc",
@@ -150,65 +241,65 @@
       "source": "hosted",
       "version": "2.1.2"
     },
-    "build": {
+    "brotli": {
       "dependency": "transitive",
       "description": {
-        "name": "build",
-        "sha256": "51dc711996cbf609b90cbe5b335bbce83143875a9d58e4b5c6d3c4f684d3dda7",
+        "name": "brotli",
+        "sha256": "7f891558ed779aab2bed874f0a36b8123f9ff3f19cf6efbee89e18ed294945ae",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.4"
+      "version": "0.6.0"
     },
-    "build_config": {
+    "build": {
       "dependency": "transitive",
       "description": {
-        "name": "build_config",
-        "sha256": "4ae2de3e1e67ea270081eaee972e1bd8f027d459f249e0f1186730784c2e7e33",
+        "name": "build",
+        "sha256": "a156715e7cd728130c592f30552575908aae5b100005fbc1f0fb16b3c03a3d10",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.2"
+      "version": "4.0.6"
     },
-    "build_daemon": {
+    "build_cli_annotations": {
       "dependency": "transitive",
       "description": {
-        "name": "build_daemon",
-        "sha256": "8e928697a82be082206edb0b9c99c5a4ad6bc31c9e9b8b2f291ae65cd4a25daa",
+        "name": "build_cli_annotations",
+        "sha256": "e563c2e01de8974566a1998410d3f6f03521788160a02503b0b1f1a46c7b3d95",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.4"
+      "version": "2.1.1"
     },
-    "build_resolvers": {
+    "build_config": {
       "dependency": "transitive",
       "description": {
-        "name": "build_resolvers",
-        "sha256": "ee4257b3f20c0c90e72ed2b57ad637f694ccba48839a821e87db762548c22a62",
+        "name": "build_config",
+        "sha256": "4070d2a59f8eec34c97c86ceb44403834899075f66e8a9d59706f8e7834f6f71",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.4"
+      "version": "1.3.0"
     },
-    "build_runner": {
-      "dependency": "direct dev",
+    "build_daemon": {
+      "dependency": "transitive",
       "description": {
-        "name": "build_runner",
-        "sha256": "382a4d649addbfb7ba71a3631df0ec6a45d5ab9b098638144faf27f02778eb53",
+        "name": "build_daemon",
+        "sha256": "bf05f6e12cfea92d3c09308d7bcdab1906cd8a179b023269eed00c071004b957",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.4"
+      "version": "4.1.1"
     },
-    "build_runner_core": {
+    "build_runner": {
       "dependency": "transitive",
       "description": {
-        "name": "build_runner_core",
-        "sha256": "85fbbb1036d576d966332a3f5ce83f2ce66a40bea1a94ad2d5fc29a19a0d3792",
+        "name": "build_runner",
+        "sha256": "521daf8d189deb79ba474e43a696b41c49fb3987818dbacf3308f1e03673a75e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.1.2"
+      "version": "2.13.1"
     },
     "built_collection": {
       "dependency": "transitive",
@@ -224,11 +315,102 @@
       "dependency": "transitive",
       "description": {
         "name": "built_value",
-        "sha256": "082001b5c3dc495d4a42f1d5789990505df20d8547d42507c29050af6933ee27",
+        "sha256": "34e4067d30ce212937df995f03b69992eea683539ceeac7f679a1f1eba055b56",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "8.12.6"
+    },
+    "cached_network_image": {
+      "dependency": "transitive",
+      "description": {
+        "name": "cached_network_image",
+        "sha256": "7c1183e361e5c8b0a0f21a28401eecdbde252441106a9816400dd4c2b2424916",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.4.1"
+    },
+    "cached_network_image_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "cached_network_image_platform_interface",
+        "sha256": "35814b016e37fbdc91f7ae18c8caf49ba5c88501813f73ce8a07027a395e2829",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.1.1"
+    },
+    "cached_network_image_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "cached_network_image_web",
+        "sha256": "980842f4e8e2535b8dbd3d5ca0b1f0ba66bf61d14cc3a17a9b4788a3685ba062",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.1"
+    },
+    "camera": {
+      "dependency": "transitive",
+      "description": {
+        "name": "camera",
+        "sha256": "87a27e0553e3432119c1c2f6e4b9a1bbf7d2c660552b910bfa59185a9facd632",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.11.2+1"
+    },
+    "camera_android_camerax": {
+      "dependency": "transitive",
+      "description": {
+        "name": "camera_android_camerax",
+        "sha256": "8516fe308bc341a5067fb1a48edff0ddfa57c0d3cdcc9dbe7ceca3ba119e2577",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.6.30"
+    },
+    "camera_avfoundation": {
+      "dependency": "transitive",
+      "description": {
+        "name": "camera_avfoundation",
+        "sha256": "11b4aee2f5e5e038982e152b4a342c749b414aa27857899d20f4323e94cb5f0b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.9.23+2"
+    },
+    "camera_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "camera_platform_interface",
+        "sha256": "7ac852d77699acee79f0d438b793feee26721841e50973576419ff5c6d95e9b7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.13.0"
+    },
+    "camera_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "camera_web",
+        "sha256": "1245a480a113437f8d46d19c0fb90cea9db921436d9cf2ba5fb11854a1312693",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.10.1"
+      "version": "0.3.5+4"
+    },
+    "cast": {
+      "dependency": "transitive",
+      "description": {
+        "path": ".",
+        "ref": "af6378574352884beab6cddec462c7fdfc9a8c35",
+        "resolved-ref": "af6378574352884beab6cddec462c7fdfc9a8c35",
+        "url": "https://github.com/guyluz11/flutter_cast.git"
+      },
+      "source": "git",
+      "version": "2.0.9"
     },
     "characters": {
       "dependency": "transitive",
@@ -240,15 +422,55 @@
       "source": "hosted",
       "version": "1.4.0"
     },
+    "charcode": {
+      "dependency": "transitive",
+      "description": {
+        "name": "charcode",
+        "sha256": "fb0f1107cac15a5ea6ef0a6ef71a807b9e4267c713bb93e00e92d737cc8dbd8a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.0"
+    },
     "checked_yaml": {
       "dependency": "transitive",
       "description": {
         "name": "checked_yaml",
-        "sha256": "feb6bed21949061731a7a75fc5d2aa727cf160b91af9a3e464c5e3a32e28b5ff",
+        "sha256": "959525d3162f249993882720d52b7e0c833978df229be20702b33d48d91de70f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.3"
+      "version": "2.0.4"
+    },
+    "chewie": {
+      "dependency": "transitive",
+      "description": {
+        "name": "chewie",
+        "sha256": "44bcfc5f0dfd1de290c87c9d86a61308b3282a70b63435d5557cfd60f54a69ca",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.13.0"
+    },
+    "cli_config": {
+      "dependency": "transitive",
+      "description": {
+        "name": "cli_config",
+        "sha256": "ac20a183a07002b700f0c25e61b7ee46b23c309d76ab7b7640a028f18e4d99ec",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.0"
+    },
+    "cli_launcher": {
+      "dependency": "transitive",
+      "description": {
+        "name": "cli_launcher",
+        "sha256": "35cf15a3ffaeb9c11849eaa0afba761bb76dceb42d050532bfd3e1299c9748cd",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.3.3+1"
     },
     "cli_util": {
       "dependency": "transitive",
@@ -261,7 +483,7 @@
       "version": "0.4.2"
     },
     "clipboard": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "clipboard",
         "sha256": "2ec38f0e59878008ceca0ab122e4bfde98847f88ef0f83331362ba4521f565a9",
@@ -280,18 +502,28 @@
       "source": "hosted",
       "version": "1.1.2"
     },
+    "code_assets": {
+      "dependency": "transitive",
+      "description": {
+        "name": "code_assets",
+        "sha256": "bf394f466ba9205f1812a0433b392d6af280f155f56651eda7c18cc32ed493b8",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.1"
+    },
     "code_builder": {
       "dependency": "transitive",
       "description": {
         "name": "code_builder",
-        "sha256": "0ec10bf4a89e4c613960bf1e8b42c64127021740fb21640c29c909826a5eea3e",
+        "sha256": "6a6cab2ba4680d6423f34a9b972a4c9a94ebe1b62ecec4e1a1f2cba91fd1319d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.10.1"
+      "version": "4.11.1"
     },
     "collection": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "collection",
         "sha256": "2f5709ae4d3d59dd8f7cd309b4e023046b57d8a6c82130785d2b0e5868084e76",
@@ -300,8 +532,19 @@
       "source": "hosted",
       "version": "1.19.1"
     },
+    "computer": {
+      "dependency": "transitive",
+      "description": {
+        "path": ".",
+        "ref": "82e365fed8a1a76f6eea0220de98389eed7b0445",
+        "resolved-ref": "82e365fed8a1a76f6eea0220de98389eed7b0445",
+        "url": "https://github.com/ente/computer.git"
+      },
+      "source": "git",
+      "version": "3.2.1"
+    },
     "confetti": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "confetti",
         "sha256": "79376a99648efbc3f23582f5784ced0fe239922bd1a0fb41f582051eba750751",
@@ -311,7 +554,7 @@
       "version": "0.8.0"
     },
     "connectivity_plus": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "connectivity_plus",
         "sha256": "051849e2bd7c7b3bc5844ea0d096609ddc3a859890ec3a9ac4a65a2620cc1f99",
@@ -324,14 +567,24 @@
       "dependency": "transitive",
       "description": {
         "name": "connectivity_plus_platform_interface",
-        "sha256": "42657c1715d48b167930d5f34d00222ac100475f73d10162ddf43e714932f204",
+        "sha256": "3c09627c536d22fd24691a905cdd8b14520de69da52c7a97499c8be5284a32ed",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.1"
+      "version": "2.1.0"
+    },
+    "conventional_commit": {
+      "dependency": "transitive",
+      "description": {
+        "name": "conventional_commit",
+        "sha256": "c40b1b449ce2a63fa2ce852f35e3890b1e182f5951819934c0e4a66254bc0dc3",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.6.1+1"
     },
     "convert": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "convert",
         "sha256": "b30acd5944035672bc15c6b7a8b47d773e41e2f17de064350988c5d02adb1c68",
@@ -340,35 +593,45 @@
       "source": "hosted",
       "version": "3.1.2"
     },
+    "coverage": {
+      "dependency": "transitive",
+      "description": {
+        "name": "coverage",
+        "sha256": "956a3de0725ca232ad353565a8290d3357592bf4250f6f298a185e2d949c5d3d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.15.1"
+    },
     "cronet_http": {
       "dependency": "transitive",
       "description": {
         "name": "cronet_http",
-        "sha256": "5ed075c59b2d4bd43af4e73d906b8082e98ecd2af9c625327370ef28361bf635",
+        "sha256": "07bfb4c6158aef72f8004631826abaeecdeaa2b6042f5f8916b8db20e1d01b4a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.4"
+      "version": "1.6.0"
     },
     "cross_file": {
       "dependency": "transitive",
       "description": {
         "name": "cross_file",
-        "sha256": "7caf6a750a0c04effbb52a676dce9a4a592e10ad35c34d6d2d0e4811160d5670",
+        "sha256": "28bb3ae56f117b5aec029d702a90f57d285cd975c3c5c281eaca38dbc47c5937",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.4+2"
+      "version": "0.3.5+2"
     },
     "crypto": {
       "dependency": "transitive",
       "description": {
         "name": "crypto",
-        "sha256": "1e445881f28f22d6140f181e07737b22f1e099a5e1ff94b0af2f9e4a463f4855",
+        "sha256": "c8ea0233063ba03258fbcf2ca4d6dadfefe14f02fab57702265467a19f27fadf",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.6"
+      "version": "3.0.7"
     },
     "csslib": {
       "dependency": "transitive",
@@ -384,34 +647,74 @@
       "dependency": "transitive",
       "description": {
         "name": "cupertino_http",
-        "sha256": "8fb9e2c36d0732d9d96abd76683406b57e78a2514e27c962e0c603dbe6f2e3f8",
+        "sha256": "82cbec60c90bf785a047a9525688b6dacac444e177e1d5a5876963d3c50369e8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "2.4.0"
+    },
+    "cupertino_icons": {
+      "dependency": "transitive",
+      "description": {
+        "name": "cupertino_icons",
+        "sha256": "ba631d1c7f7bef6b729a622b7b752645a2d076dba9976925b8f25725a30e1ee6",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.8"
+    },
+    "dart_earcut": {
+      "dependency": "transitive",
+      "description": {
+        "name": "dart_earcut",
+        "sha256": "e485001bfc05dcbc437d7bfb666316182e3522d4c3f9668048e004d0eb2ce43b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.0"
     },
     "dart_style": {
       "dependency": "transitive",
       "description": {
         "name": "dart_style",
-        "sha256": "5b236382b47ee411741447c1f1e111459c941ea1b3f2b540dde54c210a3662af",
+        "sha256": "a9c30492da18ff84efe2422ba2d319a89942d93e58eb0b73d32abe822ef54b7b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.0"
+      "version": "3.1.3"
+    },
+    "dart_ui_isolate": {
+      "dependency": "transitive",
+      "description": {
+        "name": "dart_ui_isolate",
+        "sha256": "bd531558002a00de0ac7dd73c84887dd01e652bd254d3098d7763881535196d7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.1"
     },
     "dbus": {
       "dependency": "transitive",
       "description": {
         "name": "dbus",
-        "sha256": "79e0c23480ff85dc68de79e2cd6334add97e48f7f4865d17686dd6ea81a47e8c",
+        "sha256": "0ce9b0a839e6dee59a37a623d2fc26a35bbbe6404213e419b0d6411023d62645",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.7.14"
+    },
+    "defer_pointer": {
+      "dependency": "transitive",
+      "description": {
+        "name": "defer_pointer",
+        "sha256": "d69e6f8c1d0f052d2616cc1db3782e0ea73f42e4c6f6122fd1a548dfe79faf02",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.11"
+      "version": "0.0.2"
     },
     "device_info_plus": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "device_info_plus",
         "sha256": "98f28b42168cc509abc92f88518882fd58061ea372d7999aecc424345c7bff6a",
@@ -431,37 +734,47 @@
       "version": "7.0.3"
     },
     "dio": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "dio",
-        "sha256": "253a18bbd4851fecba42f7343a1df3a9a4c1d31a2c1b37e221086b4fa8c8dbc9",
+        "sha256": "aff32c08f92787a557dd5c0145ac91536481831a01b4648136373cddb0e64f8c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.8.0+1"
+      "version": "5.9.2"
+    },
+    "dio_http2_adapter": {
+      "dependency": "transitive",
+      "description": {
+        "name": "dio_http2_adapter",
+        "sha256": "c56522c50bb3bab7e3ca77c153b0f03ae672a87d8c32e46be8f2868693ec9f0a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.7.1"
     },
     "dio_web_adapter": {
       "dependency": "transitive",
       "description": {
         "name": "dio_web_adapter",
-        "sha256": "7586e476d70caecaf1686d21eee7247ea43ef5c345eab9e0cc3583ff13378d78",
+        "sha256": "2f9e64323a7c3c7ef69567d5c800424a11f8337b8b228bad02524c9fb3c1f340",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.1"
+      "version": "2.1.2"
     },
     "dots_indicator": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "dots_indicator",
-        "sha256": "2a53e0321a3f0d87e38ef30f6e9ff1deb5d6c0e2c5708e057d26cdaa94a95f10",
+        "sha256": "c070af5058a084ba7b354df4b4c26c719595d70a3531eea6edd8af8716684ba3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.0"
+      "version": "4.0.1"
     },
     "dotted_border": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "dotted_border",
         "sha256": "99b091ec6891ba0c5331fdc2b502993c7c108f898995739a73c6845d71dad70c",
@@ -471,7 +784,7 @@
       "version": "3.1.0"
     },
     "dropdown_button2": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "dropdown_button2",
         "sha256": "b0fe8d49a030315e9eef6c7ac84ca964250155a6224d491c1365061bc974a9e1",
@@ -481,7 +794,7 @@
       "version": "2.3.9"
     },
     "email_validator": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "email_validator",
         "sha256": "b19aa5d92fdd76fbc65112060c94d45ba855105a28bb6e462de7ff03b12fa1fb",
@@ -490,195 +803,180 @@
       "source": "hosted",
       "version": "3.0.0"
     },
-    "ente_accounts": {
-      "dependency": "direct main",
+    "encrypt": {
+      "dependency": "transitive",
       "description": {
-        "path": "../../packages/accounts",
-        "relative": true
+        "name": "encrypt",
+        "sha256": "62d9aa4670cc2a8798bab89b39fc71b6dfbacf615de6cf5001fb39f7e4a996a2",
+        "url": "https://pub.dev"
       },
-      "source": "path",
-      "version": "1.0.0"
+      "source": "hosted",
+      "version": "5.0.3"
     },
-    "ente_base": {
-      "dependency": "direct main",
+    "ente_crypto_dart": {
+      "dependency": "transitive",
       "description": {
-        "path": "../../packages/base",
-        "relative": true
-      },
-      "source": "path",
-      "version": "1.0.0"
-    },
-    "ente_configuration": {
-      "dependency": "direct main",
-      "description": {
-        "path": "../../packages/configuration",
-        "relative": true
-      },
-      "source": "path",
-      "version": "1.0.0"
-    },
-    "ente_crypto_api": {
-      "dependency": "direct main",
-      "description": {
-        "path": "../../packages/ente_crypto_api",
-        "relative": true
-      },
-      "source": "path",
-      "version": "0.0.1"
-    },
-    "ente_crypto_dart": {
-      "dependency": "transitive",
-      "description": {
-        "path": ".",
-        "ref": "HEAD",
-        "resolved-ref": "dc995b62d6ec5bca3ba47966685b2af3c42235b2",
-        "url": "https://github.com/ente-io/ente_crypto_dart.git"
+        "path": ".",
+        "ref": "981a9e0f4a227023991af3332ef0e6ab6d14a1c2",
+        "resolved-ref": "981a9e0f4a227023991af3332ef0e6ab6d14a1c2",
+        "url": "https://github.com/ente/ente_crypto_dart.git"
       },
       "source": "git",
       "version": "1.0.0"
     },
-    "ente_crypto_dart_adapter": {
-      "dependency": "direct main",
+    "ente_photos_rust": {
+      "dependency": "transitive",
       "description": {
-        "path": "../../packages/ente_crypto_dart_adapter",
+        "path": "apps/photos/rust_builder",
         "relative": true
       },
       "source": "path",
       "version": "0.0.1"
     },
-    "ente_events": {
-      "dependency": "direct main",
+    "equatable": {
+      "dependency": "transitive",
       "description": {
-        "path": "../../packages/events",
-        "relative": true
+        "name": "equatable",
+        "sha256": "567c64b3cb4cf82397aac55f4f0cbd3ca20d77c6c03bedbc4ceaddc08904aef7",
+        "url": "https://pub.dev"
       },
-      "source": "path",
-      "version": "1.0.0"
+      "source": "hosted",
+      "version": "2.0.7"
     },
-    "ente_lock_screen": {
-      "dependency": "direct main",
+    "event_bus": {
+      "dependency": "transitive",
       "description": {
-        "path": "../../packages/lock_screen",
-        "relative": true
+        "name": "event_bus",
+        "sha256": "1a55e97923769c286d295240048fc180e7b0768902c3c2e869fe059aafa15304",
+        "url": "https://pub.dev"
       },
-      "source": "path",
-      "version": "1.0.0"
+      "source": "hosted",
+      "version": "2.0.1"
     },
-    "ente_logging": {
-      "dependency": "direct main",
+    "exif_reader": {
+      "dependency": "transitive",
       "description": {
-        "path": "../../packages/logging",
-        "relative": true
+        "name": "exif_reader",
+        "sha256": "8491a1733f31b5b0c49d05e3fd2690538f1906b52f156d9d1fe7fad9d76bcced",
+        "url": "https://pub.dev"
       },
-      "source": "path",
-      "version": "1.0.0"
+      "source": "hosted",
+      "version": "4.1.0"
     },
-    "ente_network": {
-      "dependency": "direct main",
+    "expandable": {
+      "dependency": "transitive",
       "description": {
-        "path": "../../packages/network",
-        "relative": true
+        "name": "expandable",
+        "sha256": "9604d612d4d1146dafa96c6d8eec9c2ff0994658d6d09fed720ab788c7f5afc2",
+        "url": "https://pub.dev"
       },
-      "source": "path",
-      "version": "1.0.0"
+      "source": "hosted",
+      "version": "5.0.1"
     },
-    "ente_pure_utils": {
-      "dependency": "direct main",
+    "expansion_tile_card": {
+      "dependency": "transitive",
       "description": {
-        "path": "../../packages/ente_pure_utils",
-        "relative": true
+        "name": "expansion_tile_card",
+        "sha256": "27ce4cb518f00e21d0f2309aaa6462b26b148e93cee2029a73088cecf42b1eb0",
+        "url": "https://pub.dev"
       },
-      "source": "path",
-      "version": "1.0.0"
+      "source": "hosted",
+      "version": "3.0.0"
     },
-    "ente_qr": {
-      "dependency": "direct main",
+    "extended_image": {
+      "dependency": "transitive",
       "description": {
-        "path": "plugins/qr",
-        "relative": true
+        "name": "extended_image",
+        "sha256": "85199f9233e03abc2ce2e68cbb2991648666af4a527ae4e6250935be8edfddae",
+        "url": "https://pub.dev"
       },
-      "source": "path",
-      "version": "0.0.1"
+      "source": "hosted",
+      "version": "9.1.0"
     },
-    "ente_strings": {
-      "dependency": "direct main",
+    "extended_image_library": {
+      "dependency": "transitive",
       "description": {
-        "path": "../../packages/strings",
-        "relative": true
+        "name": "extended_image_library",
+        "sha256": "e61dafd94400fff6ef7ed1523d445ff3af137f198f3228e4a3107bc5b4bec5d1",
+        "url": "https://pub.dev"
       },
-      "source": "path",
-      "version": "1.0.0"
+      "source": "hosted",
+      "version": "4.0.6"
     },
-    "ente_ui": {
-      "dependency": "direct main",
+    "fade_indexed_stack": {
+      "dependency": "transitive",
       "description": {
-        "path": "../../packages/ui",
-        "relative": true
+        "name": "fade_indexed_stack",
+        "sha256": "0d625709d0bf6d0fa275cfa4eba84695fdea93d672c47413cdb49bcbe758a9f3",
+        "url": "https://pub.dev"
       },
-      "source": "path",
-      "version": "1.0.0"
+      "source": "hosted",
+      "version": "0.2.2"
     },
-    "ente_utils": {
-      "dependency": "direct main",
+    "fake_async": {
+      "dependency": "transitive",
       "description": {
-        "path": "../../packages/utils",
-        "relative": true
+        "name": "fake_async",
+        "sha256": "5368f224a74523e8d2e7399ea1638b37aecfca824a3cc4dfdf77bf1fa905ac44",
+        "url": "https://pub.dev"
       },
-      "source": "path",
-      "version": "1.0.0"
+      "source": "hosted",
+      "version": "1.3.3"
     },
-    "event_bus": {
-      "dependency": "direct main",
+    "fast_base58": {
+      "dependency": "transitive",
       "description": {
-        "name": "event_bus",
-        "sha256": "1a55e97923769c286d295240048fc180e7b0768902c3c2e869fe059aafa15304",
+        "name": "fast_base58",
+        "sha256": "611f65633b734f27a850b51371b3eba993a5165650e12e8e7b02959f3768ba06",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.1"
+      "version": "0.2.1"
     },
-    "expandable": {
-      "dependency": "direct main",
+    "ffi": {
+      "dependency": "transitive",
       "description": {
-        "name": "expandable",
-        "sha256": "9604d612d4d1146dafa96c6d8eec9c2ff0994658d6d09fed720ab788c7f5afc2",
+        "name": "ffi",
+        "sha256": "6d7fd89431262d8f3125e81b50d3847a091d846eafcd4fdb88dd06f36d705a45",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.0.1"
+      "version": "2.2.0"
     },
-    "expansion_tile_card": {
-      "dependency": "direct main",
+    "ffigen": {
+      "dependency": "transitive",
       "description": {
-        "name": "expansion_tile_card",
-        "sha256": "27ce4cb518f00e21d0f2309aaa6462b26b148e93cee2029a73088cecf42b1eb0",
+        "name": "ffigen",
+        "sha256": "10cb41647d73e0204f8d35138a3f20eb52418cce96599ad49167b1111e59a557",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.0"
+      "version": "13.0.0"
     },
-    "fake_async": {
+    "ffmpeg_kit_flutter": {
       "dependency": "transitive",
       "description": {
-        "name": "fake_async",
-        "sha256": "5368f224a74523e8d2e7399ea1638b37aecfca824a3cc4dfdf77bf1fa905ac44",
-        "url": "https://pub.dev"
+        "path": "flutter/flutter",
+        "ref": "15afc08775a75fe9c12de3366fa99e39bf171ccc",
+        "resolved-ref": "15afc08775a75fe9c12de3366fa99e39bf171ccc",
+        "url": "https://github.com/ente/ffmpeg-kit"
       },
-      "source": "hosted",
-      "version": "1.3.3"
+      "source": "git",
+      "version": "6.0.3"
     },
-    "ffi": {
-      "dependency": "direct main",
+    "ffmpeg_kit_flutter_platform_interface": {
+      "dependency": "transitive",
       "description": {
-        "name": "ffi",
-        "sha256": "289279317b4b16eb2bb7e271abccd4bf84ec9bdcbe999e278a94b804f5630418",
-        "url": "https://pub.dev"
+        "path": "flutter/flutter_platform_interface",
+        "ref": "15afc08775a75fe9c12de3366fa99e39bf171ccc",
+        "resolved-ref": "15afc08775a75fe9c12de3366fa99e39bf171ccc",
+        "url": "https://github.com/ente/ffmpeg-kit"
       },
-      "source": "hosted",
-      "version": "2.1.4"
+      "source": "git",
+      "version": "0.2.1"
     },
     "figma_squircle": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "figma_squircle",
         "sha256": "7de45eb9ec66f1c3fea65587d94d66c31e97a9d9068b38bd23d3461aaab5119a",
@@ -698,17 +996,17 @@
       "version": "7.0.1"
     },
     "file_picker": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "file_picker",
-        "sha256": "e7e16c9d15c36330b94ca0e2ad8cb61f93cd5282d0158c09805aed13b5452f22",
+        "sha256": "57d9a1dd5063f85fa3107fb42d1faffda52fdc948cefd5fe5ea85267a5fc7343",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.3.2"
+      "version": "10.3.10"
     },
     "file_saver": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "file_saver",
         "sha256": "9d93db09bd4da9e43238f9dd485360fc51a5c138eea5ef5f407ec56e58079ac0",
@@ -717,8 +1015,68 @@
       "source": "hosted",
       "version": "0.3.1"
     },
+    "firebase_core": {
+      "dependency": "transitive",
+      "description": {
+        "name": "firebase_core",
+        "sha256": "c6e8a6bf883d8ddd0dec39be90872daca65beaa6f4cff0051ed3b16c56b82e9f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.15.1"
+    },
+    "firebase_core_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "firebase_core_platform_interface",
+        "sha256": "0ecda14c1bfc9ed8cac303dd0f8d04a320811b479362a9a4efb14fd331a473ce",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "6.0.3"
+    },
+    "firebase_core_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "firebase_core_web",
+        "sha256": "0ed0dc292e8f9ac50992e2394e9d336a0275b6ae400d64163fdf0a8a8b556c37",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.24.1"
+    },
+    "firebase_messaging": {
+      "dependency": "transitive",
+      "description": {
+        "name": "firebase_messaging",
+        "sha256": "0f3363f97672eb9f65609fa00ed2f62cc8ec93e7e2d4def99726f9165d3d8a73",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "15.2.9"
+    },
+    "firebase_messaging_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "firebase_messaging_platform_interface",
+        "sha256": "7a05ef119a14c5f6a9440d1e0223bcba20c8daf555450e119c4c477bf2c3baa9",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.6.9"
+    },
+    "firebase_messaging_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "firebase_messaging_web",
+        "sha256": "a4547f76da2a905190f899eb4d0150e1d0fd52206fce469d9f05ae15bb68b2c5",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.10.9"
+    },
     "fixnum": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "fixnum",
         "sha256": "b6dc7065e46c974bc7c5f143080a6764ec7a4be6da1285ececdc37be96de53be",
@@ -727,25 +1085,14 @@
       "source": "hosted",
       "version": "1.1.1"
     },
-    "fk_user_agent": {
-      "dependency": "direct main",
-      "description": {
-        "path": ".",
-        "ref": "458046cd9a88924e5074d96ba45397219d53b230",
-        "resolved-ref": "458046cd9a88924e5074d96ba45397219d53b230",
-        "url": "https://github.com/flutter-fast-kit/fk_user_agent"
-      },
-      "source": "git",
-      "version": "2.1.0"
-    },
     "flutter": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": "flutter",
       "source": "sdk",
       "version": "0.0.0"
     },
     "flutter_animate": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_animate",
         "sha256": "7befe2d3252728afb77aecaaea1dec88a89d35b9b1d2eea6d04479e8af9117b5",
@@ -754,8 +1101,18 @@
       "source": "hosted",
       "version": "4.5.2"
     },
+    "flutter_cache_manager": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_cache_manager",
+        "sha256": "400b6592f16a4409a7f2bb929a9a7e38c72cceb8ffb99ee57bbf2cb2cecf8386",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.4.1"
+    },
     "flutter_context_menu": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_context_menu",
         "sha256": "5e9c62a5937aba135e3787711b04c73b78729a9751c6c71c2bece4ed9a480d76",
@@ -764,8 +1121,18 @@
       "source": "hosted",
       "version": "0.2.4"
     },
+    "flutter_cube": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_cube",
+        "sha256": "71cf679a251166eb97f86751c56582b09abdbf859485fbf60524948813914c3b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.1"
+    },
     "flutter_displaymode": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_displaymode",
         "sha256": "42c5e9abd13d28ed74f701b60529d7f8416947e58256e6659c5550db719c57ef",
@@ -774,8 +1141,24 @@
       "source": "hosted",
       "version": "0.6.0"
     },
+    "flutter_driver": {
+      "dependency": "transitive",
+      "description": "flutter",
+      "source": "sdk",
+      "version": "0.0.0"
+    },
+    "flutter_easyloading": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_easyloading",
+        "sha256": "ba21a3c883544e582f9cc455a4a0907556714e1e9cf0eababfcb600da191d17c",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.0.5"
+    },
     "flutter_email_sender": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_email_sender",
         "sha256": "d39eb5e91358fc19ec4050da69accec21f9d5b2b6bcf188aa246327b6ca2352c",
@@ -784,8 +1167,68 @@
       "source": "hosted",
       "version": "7.0.0"
     },
+    "flutter_image_compress": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_image_compress",
+        "sha256": "51d23be39efc2185e72e290042a0da41aed70b14ef97db362a6b5368d0523b27",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.4.0"
+    },
+    "flutter_image_compress_common": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_image_compress_common",
+        "sha256": "c5c5d50c15e97dd7dc72ff96bd7077b9f791932f2076c5c5b6c43f2c88607bfb",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.6"
+    },
+    "flutter_image_compress_macos": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_image_compress_macos",
+        "sha256": "20019719b71b743aba0ef874ed29c50747461e5e8438980dfa5c2031898f7337",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.3"
+    },
+    "flutter_image_compress_ohos": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_image_compress_ohos",
+        "sha256": "e76b92bbc830ee08f5b05962fc78a532011fcd2041f620b5400a593e96da3f51",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.3"
+    },
+    "flutter_image_compress_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_image_compress_platform_interface",
+        "sha256": "579cb3947fd4309103afe6442a01ca01e1e6f93dc53bb4cbd090e8ce34a41889",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.5"
+    },
+    "flutter_image_compress_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_image_compress_web",
+        "sha256": "b9b141ac7c686a2ce7bb9a98176321e1182c9074650e47bb140741a44b6f5a96",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.5"
+    },
     "flutter_inappwebview": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_inappwebview",
         "sha256": "80092d13d3e29b6227e25b67973c67c7210bd5e35c4b747ca908e31eb71a46d5",
@@ -808,11 +1251,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_inappwebview_internal_annotations",
-        "sha256": "787171d43f8af67864740b6f04166c13190aa74a1468a1f1f1e9ee5b90c359cd",
+        "sha256": "e30fba942e3debea7b7e6cdd4f0f59ce89dd403a9865193e3221293b6d1544c6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.0"
+      "version": "1.3.0"
     },
     "flutter_inappwebview_ios": {
       "dependency": "transitive",
@@ -865,7 +1308,7 @@
       "version": "0.6.0"
     },
     "flutter_launcher_icons": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_launcher_icons",
         "sha256": "10f13781741a2e3972126fae08393d3c4e01fa4cd7473326b94b72cf594195e7",
@@ -874,75 +1317,124 @@
       "source": "hosted",
       "version": "0.14.4"
     },
-    "flutter_local_authentication": {
-      "dependency": "direct main",
+    "flutter_lints": {
+      "dependency": "direct dev",
       "description": {
-        "path": ".",
-        "ref": "1ac346a04592a05fd75acccf2e01fa3c7e955d96",
-        "resolved-ref": "1ac346a04592a05fd75acccf2e01fa3c7e955d96",
-        "url": "https://github.com/eaceto/flutter_local_authentication"
+        "name": "flutter_lints",
+        "sha256": "3105dc8492f6183fb076ccf1f351ac3d60564bff92e20bfc4af9cc1651f4e7e1",
+        "url": "https://pub.dev"
       },
-      "source": "git",
-      "version": "1.2.0"
+      "source": "hosted",
+      "version": "6.0.0"
     },
     "flutter_local_notifications": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_local_notifications",
-        "sha256": "ef41ae901e7529e52934feba19ed82827b11baa67336829564aeab3129460610",
+        "sha256": "edae0c34573233ab03f5ba1f07465e55c384743893042cb19e010b4ee8541c12",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "18.0.1"
+      "version": "19.3.0"
     },
     "flutter_local_notifications_linux": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_local_notifications_linux",
-        "sha256": "8f685642876742c941b29c32030f6f4f6dacd0e4eaecb3efbb187d6a3812ca01",
+        "sha256": "e3c277b2daab8e36ac5a6820536668d07e83851aeeb79c446e525a70710770a5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.0.0"
+      "version": "6.0.0"
     },
     "flutter_local_notifications_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_local_notifications_platform_interface",
-        "sha256": "6c5b83c86bf819cdb177a9247a3722067dd8cc6313827ce7c77a4b238a26fd52",
+        "sha256": "277d25d960c15674ce78ca97f57d0bae2ee401c844b6ac80fcd972a9c99d09fe",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.0.0"
+      "version": "9.1.0"
     },
-    "flutter_localizations": {
-      "dependency": "direct main",
-      "description": "flutter",
-      "source": "sdk",
+    "flutter_local_notifications_windows": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_local_notifications_windows",
+        "sha256": "8d658f0d367c48bd420e7cf2d26655e2d1130147bca1eea917e576ca76668aaf",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.3"
+    },
+    "flutter_localizations": {
+      "dependency": "transitive",
+      "description": "flutter",
+      "source": "sdk",
       "version": "0.0.0"
     },
+    "flutter_map": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_map",
+        "sha256": "2ecb34619a4be19df6f40c2f8dce1591675b4eff7a6857bd8f533706977385da",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "7.0.2"
+    },
+    "flutter_map_marker_cluster": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_map_marker_cluster",
+        "sha256": "2c1fb4d7a2105c4bbeb89be215320507f4b71b2036df4341fab9d2aa677d3ae9",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.0"
+    },
+    "flutter_map_marker_popup": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_map_marker_popup",
+        "sha256": "a7540538114b5d1627ab67b498273d66bc36090385412ae49ef215af4a2861c5",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "7.0.0"
+    },
     "flutter_native_splash": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_native_splash",
-        "sha256": "8321a6d11a8d13977fa780c89de8d257cce3d841eecfb7a4cadffcc4f12d82dc",
+        "sha256": "4fb9f4113350d3a80841ce05ebf1976a36de622af7d19aca0ca9a9911c7ff002",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.6"
+      "version": "2.4.7"
     },
     "flutter_plugin_android_lifecycle": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_plugin_android_lifecycle",
-        "sha256": "f948e346c12f8d5480d2825e03de228d0eb8c3a737e4cdaa122267b89c022b5e",
+        "sha256": "3854fe5e3bff0b113c658f260b90c95dea17c92db0f2addeac2e343dd9969785",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.28"
+      "version": "2.0.35"
+    },
+    "flutter_rust_bridge": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_rust_bridge",
+        "sha256": "e87d6b9ee934dcd24a128ccb2bd91905d2d5fe5c06245d6a8f5477d4907a437a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.12.0"
     },
     "flutter_secure_storage": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_secure_storage",
         "sha256": "ffdbb60130e4665d2af814a0267c481bcf522c41ae2e43caf69fa0146876d685",
@@ -1011,8 +1503,19 @@
       "source": "hosted",
       "version": "0.1.3"
     },
+    "flutter_sodium": {
+      "dependency": "transitive",
+      "description": {
+        "path": ".",
+        "ref": "a05d5b1bfdce64a387f8f5970160b22ce7b88282",
+        "resolved-ref": "a05d5b1bfdce64a387f8f5970160b22ce7b88282",
+        "url": "https://github.com/ente/flutter_sodium"
+      },
+      "source": "git",
+      "version": "0.2.0"
+    },
     "flutter_speed_dial": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_speed_dial",
         "sha256": "698a037274a66dbae8697c265440e6acb6ab6cae9ac5f95c749e7944d8f28d41",
@@ -1021,8 +1524,18 @@
       "source": "hosted",
       "version": "7.0.0"
     },
+    "flutter_spinkit": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_spinkit",
+        "sha256": "d2696eed13732831414595b98863260e33e8882fc069ee80ec35d4ac9ddb0472",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.2.1"
+    },
     "flutter_staggered_grid_view": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_staggered_grid_view",
         "sha256": "19e7abb550c96fbfeb546b23f3ff356ee7c59a019a651f8f102a4ba9b7349395",
@@ -1032,21 +1545,31 @@
       "version": "0.7.0"
     },
     "flutter_svg": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "flutter_svg",
-        "sha256": "cd57f7969b4679317c17af6fd16ee233c1e60a82ed209d8a475c54fd6fd6f845",
+        "sha256": "35882981abcbfb8c15b286f0cd690ff25bac12d95eff3e25ee207f37d4c42e7f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "2.3.0"
     },
     "flutter_test": {
-      "dependency": "direct dev",
+      "dependency": "transitive",
       "description": "flutter",
       "source": "sdk",
       "version": "0.0.0"
     },
+    "flutter_timezone": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_timezone",
+        "sha256": "13b2109ad75651faced4831bf262e32559e44aa549426eab8a597610d385d934",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.1.1"
+    },
     "flutter_web_plugins": {
       "dependency": "transitive",
       "description": "flutter",
@@ -1054,24 +1577,44 @@
       "version": "0.0.0"
     },
     "fluttertoast": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "fluttertoast",
-        "sha256": "25e51620424d92d3db3832464774a6143b5053f15e382d8ffbfd40b6e795dcf1",
+        "sha256": "90778fe0497fe3a09166e8cf2e0867310ff434b794526589e77ec03cf08ba8e8",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "8.2.14"
+    },
+    "fraction": {
+      "dependency": "transitive",
+      "description": {
+        "name": "fraction",
+        "sha256": "dd487c01c0bfdcccc44d15250b24b4bee94b6981e01e8c41007a1b02f395ea01",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.0.5"
+    },
+    "freezed": {
+      "dependency": "transitive",
+      "description": {
+        "name": "freezed",
+        "sha256": "13065f10e135263a4f5a4391b79a8efc5fb8106f8dd555a9e49b750b45393d77",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.2.12"
+      "version": "3.2.3"
     },
     "freezed_annotation": {
       "dependency": "transitive",
       "description": {
         "name": "freezed_annotation",
-        "sha256": "c2e2d632dd9b8a2b7751117abcfc2b4888ecfe181bd9fca7170d9ef02e595fe2",
+        "sha256": "7294967ff0a6d98638e7acb774aac3af2550777accd8149c90af5b014e6d44d8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.4"
+      "version": "3.1.0"
     },
     "frontend_server_client": {
       "dependency": "transitive",
@@ -1083,6 +1626,12 @@
       "source": "hosted",
       "version": "4.0.0"
     },
+    "fuchsia_remote_debug_protocol": {
+      "dependency": "transitive",
+      "description": "flutter",
+      "source": "sdk",
+      "version": "0.0.0"
+    },
     "glob": {
       "dependency": "transitive",
       "description": {
@@ -1093,18 +1642,8 @@
       "source": "hosted",
       "version": "2.1.3"
     },
-    "google_nav_bar": {
-      "dependency": "direct main",
-      "description": {
-        "name": "google_nav_bar",
-        "sha256": "bb12dd21514ee1b041ab3127673e2fd85e693337df308f7f2b75cd1e8e92eaf4",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "5.0.7"
-    },
     "gradient_borders": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "gradient_borders",
         "sha256": "b1cd969552c83f458ff755aa68e13a0327d09f06c3f42f471b423b01427f21f8",
@@ -1127,21 +1666,21 @@
       "dependency": "transitive",
       "description": {
         "name": "gtk",
-        "sha256": "e8ce9ca4b1df106e4d72dad201d345ea1a036cc12c360f1a7d5a758f78ffa42c",
+        "sha256": "4ff85b2a16724029dd9e5bbb5a94b6918f9973f74ba571c949d2002801879cf5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.0"
+      "version": "2.2.0"
     },
     "hashlib": {
       "dependency": "transitive",
       "description": {
         "name": "hashlib",
-        "sha256": "a7b34c92005e9ccf462b71bcab40b5d5cff53669c7e87e6c7277f18bb075bf05",
+        "sha256": "f547a6273fa2bba211e903f32b234a6a7097aca1d218d2391f40021d25e7f200",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.21.3"
+      "version": "1.24.0"
     },
     "hashlib_codecs": {
       "dependency": "transitive",
@@ -1163,6 +1702,26 @@
       "source": "hosted",
       "version": "0.2.0"
     },
+    "home_widget": {
+      "dependency": "transitive",
+      "description": {
+        "name": "home_widget",
+        "sha256": "ad9634ef5894f3bac73f04d59e2e5151a39798f49985399fd928dadc828d974a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.8.0"
+    },
+    "hooks": {
+      "dependency": "transitive",
+      "description": {
+        "name": "hooks",
+        "sha256": "9a62a50b50b769a737bc0a8ff381f333529df3ab746b2f6b02e83760231455ba",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.2"
+    },
     "html": {
       "dependency": "transitive",
       "description": {
@@ -1173,15 +1732,45 @@
       "source": "hosted",
       "version": "0.15.6"
     },
+    "html_unescape": {
+      "dependency": "transitive",
+      "description": {
+        "name": "html_unescape",
+        "sha256": "15362d7a18f19d7b742ef8dcb811f5fd2a2df98db9f80ea393c075189e0b61e3",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.0"
+    },
     "http": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "http",
-        "sha256": "2c11f3f94c687ee9bad77c171151672986360b2b001d109814ee7140b2cf261b",
+        "sha256": "87721a4a50b19c7f1d49001e51409bddc46303966ce89a65af4f4e6004896412",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.0"
+      "version": "1.6.0"
+    },
+    "http2": {
+      "dependency": "transitive",
+      "description": {
+        "name": "http2",
+        "sha256": "382d3aefc5bd6dc68c6b892d7664f29b5beb3251611ae946a98d35158a82bbfa",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.3.1"
+    },
+    "http_client_helper": {
+      "dependency": "transitive",
+      "description": {
+        "name": "http_client_helper",
+        "sha256": "8a9127650734da86b5c73760de2b404494c968a3fd55602045ffec789dac3cb1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.0.0"
     },
     "http_multi_server": {
       "dependency": "transitive",
@@ -1214,17 +1803,17 @@
       "version": "0.1.0"
     },
     "hugeicons": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "hugeicons",
-        "sha256": "036d917bd12e2dee331de7910a11417ebf6c80be1962c0d63ee945e3184f0937",
+        "sha256": "5a4bb3f3e0a34df5ab8c41f43eb8c63382af8b3dcb8d63e8231b3d4dda3433e5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.1"
+      "version": "1.1.7"
     },
     "image": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "image",
         "sha256": "4e973fcf4caae1a4be2fa0a13157aa38a8f9cb049db6529aa00b4d71abc4d928",
@@ -1233,8 +1822,54 @@
       "source": "hosted",
       "version": "4.5.4"
     },
+    "in_app_purchase": {
+      "dependency": "transitive",
+      "description": {
+        "name": "in_app_purchase",
+        "sha256": "11a40f148eeb4f681a0572003e2b33432e110c90c1bbb4f9ef83b81ec0c4f737",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.2.1"
+    },
+    "in_app_purchase_android": {
+      "dependency": "transitive",
+      "description": {
+        "name": "in_app_purchase_android",
+        "sha256": "518b48a385dfc1aa278080472969c6cee0c3d41ef8b9511b0071dd015473ecf1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.4.0+11"
+    },
+    "in_app_purchase_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "in_app_purchase_platform_interface",
+        "sha256": "0b0076cac8ce4fa7048f01e76af8b123aeb6a7c4e0dea2a5206d6664454f3e36",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.1"
+    },
+    "in_app_purchase_storekit": {
+      "dependency": "transitive",
+      "description": {
+        "name": "in_app_purchase_storekit",
+        "sha256": "6ce1361278cacc0481508989ba419b2c9f46a2b0dc54b3fe54f5ee63c2718fef",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.3.22+1"
+    },
+    "integration_test": {
+      "dependency": "transitive",
+      "description": "flutter",
+      "source": "sdk",
+      "version": "0.0.0"
+    },
     "intl": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "intl",
         "sha256": "3df61194eb431efc39c4ceba583b95633a403f46c9fd341e550ce0bfa50e9aa5",
@@ -1244,7 +1879,7 @@
       "version": "0.20.2"
     },
     "io": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "io",
         "sha256": "dfd5a80599cf0165756e3181807ed3e77daf6dd4137caaad72d0b7931597650b",
@@ -1253,15 +1888,35 @@
       "source": "hosted",
       "version": "1.0.5"
     },
+    "iso_base_media": {
+      "dependency": "transitive",
+      "description": {
+        "name": "iso_base_media",
+        "sha256": "7716f5c57d342e50673cd5b8eaca3e7f7c624145c637602fbe564b8396d50a85",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "6.3.2"
+    },
     "jni": {
       "dependency": "transitive",
       "description": {
         "name": "jni",
-        "sha256": "459727a9daf91bdfb39b014cf3c186cf77f0136124a274ac83c186e12262ac4e",
+        "sha256": "d2c361082d554d4593c3012e26f6b188f902acd291330f13d6427641a92b3da1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.12.2"
+      "version": "0.14.2"
+    },
+    "jpeg_markers": {
+      "dependency": "transitive",
+      "description": {
+        "name": "jpeg_markers",
+        "sha256": "9417cd62862e5e9f38087bb13193623c1be70c477d93c329540f105643716059",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.7.0"
     },
     "js": {
       "dependency": "transitive",
@@ -1274,7 +1929,7 @@
       "version": "0.6.7"
     },
     "json_annotation": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "json_annotation",
         "sha256": "1ce844379ca14835a50d2f019a3099f419082cfdd231cd86a142af94dd5c6bb1",
@@ -1284,17 +1939,57 @@
       "version": "4.9.0"
     },
     "json_serializable": {
-      "dependency": "direct dev",
+      "dependency": "transitive",
       "description": {
         "name": "json_serializable",
-        "sha256": "c50ef5fc083d5b5e12eef489503ba3bf5ccc899e487d691584699b4bdefeea8c",
+        "sha256": "c5b2ee75210a0f263c6c7b9eeea80553dbae96ea1bf57f02484e806a3ffdffa3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.9.5"
+      "version": "6.11.2"
+    },
+    "just_audio": {
+      "dependency": "transitive",
+      "description": {
+        "name": "just_audio",
+        "sha256": "9694e4734f515f2a052493d1d7e0d6de219ee0427c7c29492e246ff32a219908",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.10.5"
+    },
+    "just_audio_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "just_audio_platform_interface",
+        "sha256": "2532c8d6702528824445921c5ff10548b518b13f808c2e34c2fd54793b999a6a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.6.0"
+    },
+    "just_audio_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "just_audio_web",
+        "sha256": "6ba8a2a7e87d57d32f0f7b42856ade3d6a9fbe0f1a11fabae0a4f00bb73f0663",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.4.16"
+    },
+    "latlong2": {
+      "dependency": "transitive",
+      "description": {
+        "name": "latlong2",
+        "sha256": "98227922caf49e6056f91b6c56945ea1c7b166f28ffcd5fb8e72fc0b453cc8fe",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.9.1"
     },
     "launcher_icon_switcher": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "launcher_icon_switcher",
         "sha256": "a1e0778ed016107077f54f22b4987f322315de8d3df31a6ed494134f55c0ff41",
@@ -1307,94 +2002,124 @@
       "dependency": "transitive",
       "description": {
         "name": "leak_tracker",
-        "sha256": "6bb818ecbdffe216e81182c2f0714a2e62b593f4a4f13098713ff1685dfb6ab0",
+        "sha256": "33e2e26bdd85a0112ec15400c8cbffea70d0f9c3407491f672a2fad47915e2de",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.0.9"
+      "version": "11.0.2"
     },
     "leak_tracker_flutter_testing": {
       "dependency": "transitive",
       "description": {
         "name": "leak_tracker_flutter_testing",
-        "sha256": "f8b613e7e6a13ec79cfdc0e97638fddb3ab848452eff057653abd3edba760573",
+        "sha256": "1dbc140bb5a23c75ea9c4811222756104fbcd1a27173f0c34ca01e16bea473c1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.9"
+      "version": "3.0.10"
     },
     "leak_tracker_testing": {
       "dependency": "transitive",
       "description": {
         "name": "leak_tracker_testing",
-        "sha256": "6ba465d5d76e67ddf503e1161d1f4a6bc42306f9d66ca1e8f079a47290fb06d3",
+        "sha256": "8d5a2d49f4a66b49744b23b018848400d23e54caf9463f4eb20df3eb8acb2eb1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.1"
+      "version": "3.0.2"
     },
     "lints": {
-      "dependency": "direct dev",
+      "dependency": "transitive",
       "description": {
         "name": "lints",
-        "sha256": "c35bb79562d980e9a453fc715854e1ed39e24e7d0297a880ef54e17f9874a9d7",
+        "sha256": "12f842a479589fea194fe5c5a3095abc7be0c1f2ddfa9a0e76aed1dbd26a87df",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.1"
+      "version": "6.1.0"
+    },
+    "listen_sharing_intent": {
+      "dependency": "transitive",
+      "description": {
+        "name": "listen_sharing_intent",
+        "sha256": "df12e6c78666018985c39df494fc12412ece6510c38c79fe1230f2abef0965fa",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.9.2"
+    },
+    "lists": {
+      "dependency": "transitive",
+      "description": {
+        "name": "lists",
+        "sha256": "4ca5c19ae4350de036a7e996cdd1ee39c93ac0a2b840f4915459b7d0a7d4ab27",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.1"
     },
     "local_auth": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "local_auth",
-        "sha256": "434d854cf478f17f12ab29a76a02b3067f86a63a6d6c4eb8fbfdcfe4879c1b7b",
+        "sha256": "ae6f382f638108c6becd134318d7c3f0a93875383a54010f61d7c97ac05d5137",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.0"
+      "version": "3.0.1"
     },
     "local_auth_android": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "local_auth_android",
-        "sha256": "63ad7ca6396290626dc0cb34725a939e4cfe965d80d36112f08d49cf13a8136e",
+        "sha256": "b201c006fa769c23386f89aa6837ec0eb8179fcfb212eadcf87b422b3f9a6a78",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.49"
+      "version": "2.0.8"
     },
     "local_auth_darwin": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "local_auth_darwin",
-        "sha256": "25163ce60a5a6c468cf7a0e3dc8a165f824cabc2aa9e39a5e9fc5c2311b7686f",
+        "sha256": "a8c3d4e17454111f7fd31ff72a31222359f6059f7fe956c2dcfe0f88f49826d4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.5.0"
+      "version": "2.0.3"
     },
     "local_auth_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "local_auth_platform_interface",
-        "sha256": "1b842ff177a7068442eae093b64abe3592f816afd2a533c0ebcdbe40f9d2075a",
+        "sha256": "f98b8e388588583d3f781f6806e4f4c9f9e189d898d27f0c249b93a1973dd122",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.10"
+      "version": "1.1.0"
     },
     "local_auth_windows": {
       "dependency": "transitive",
       "description": {
         "name": "local_auth_windows",
-        "sha256": "bc4e66a29b0fdf751aafbec923b5bed7ad6ed3614875d8151afe2578520b2ab5",
+        "sha256": "be12c5b8ba5e64896983123655c5f67d2484ecfcc95e367952ad6e3bff94cb16",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.11"
+      "version": "2.0.1"
+    },
+    "logger": {
+      "dependency": "transitive",
+      "description": {
+        "name": "logger",
+        "sha256": "25aee487596a6257655a1e091ec2ae66bc30e7af663592cc3a27e6591e05035c",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.7.0"
     },
     "logging": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "logging",
         "sha256": "c8245ada5f1717ed44271ed1c26b8ce85ca3228fd2ffdb75468ab01979309d61",
@@ -1403,6 +2128,26 @@
       "source": "hosted",
       "version": "1.3.0"
     },
+    "lottie": {
+      "dependency": "transitive",
+      "description": {
+        "name": "lottie",
+        "sha256": "c5fa04a80a620066c15cf19cc44773e19e9b38e989ff23ea32e5903ef1015950",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.3.1"
+    },
+    "maps_launcher": {
+      "dependency": "transitive",
+      "description": {
+        "name": "maps_launcher",
+        "sha256": "dac4c609720211fa6336b5903d917fe45e545c6b5665978efc3db2a3f436b1ae",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.0.0+1"
+    },
     "matcher": {
       "dependency": "transitive",
       "description": {
@@ -1423,6 +2168,107 @@
       "source": "hosted",
       "version": "0.11.1"
     },
+    "media_extension": {
+      "dependency": "transitive",
+      "description": {
+        "path": ".",
+        "ref": "7dfca297926ad113780e8151d58262bf5f8c8e9c",
+        "resolved-ref": "7dfca297926ad113780e8151d58262bf5f8c8e9c",
+        "url": "https://github.com/ente/media_extension.git"
+      },
+      "source": "git",
+      "version": "1.0.2"
+    },
+    "media_kit": {
+      "dependency": "transitive",
+      "description": {
+        "name": "media_kit",
+        "sha256": "dfd5ab85d49a1806b1314a0b81f3d14da48f0db0a657336b2d77c5f17db28944",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.2"
+    },
+    "media_kit_libs_android_video": {
+      "dependency": "transitive",
+      "description": {
+        "name": "media_kit_libs_android_video",
+        "sha256": "3f6274e5ab2de512c286a25c327288601ee445ed8ac319e0ef0b66148bd8f76c",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.8"
+    },
+    "media_kit_libs_ios_video": {
+      "dependency": "transitive",
+      "description": {
+        "name": "media_kit_libs_ios_video",
+        "sha256": "b5382994eb37a4564c368386c154ad70ba0cc78dacdd3fb0cd9f30db6d837991",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.4"
+    },
+    "media_kit_libs_linux": {
+      "dependency": "transitive",
+      "description": {
+        "name": "media_kit_libs_linux",
+        "sha256": "2b473399a49ec94452c4d4ae51cfc0f6585074398d74216092bf3d54aac37ecf",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.1"
+    },
+    "media_kit_libs_macos_video": {
+      "dependency": "transitive",
+      "description": {
+        "name": "media_kit_libs_macos_video",
+        "sha256": "f26aa1452b665df288e360393758f84b911f70ffb3878032e1aabba23aa1032d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.4"
+    },
+    "media_kit_libs_video": {
+      "dependency": "transitive",
+      "description": {
+        "name": "media_kit_libs_video",
+        "sha256": "2b235b5dac79c6020e01eef5022c6cc85fedc0df1738aadc6ea489daa12a92a9",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.7"
+    },
+    "media_kit_libs_windows_video": {
+      "dependency": "transitive",
+      "description": {
+        "name": "media_kit_libs_windows_video",
+        "sha256": "dff76da2778729ab650229e6b4ec6ec111eb5151431002cbd7ea304ff1f112ab",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.11"
+    },
+    "media_kit_video": {
+      "dependency": "transitive",
+      "description": {
+        "name": "media_kit_video",
+        "sha256": "eac9b5f27310afe6def49f9b785cef155f99f1db6079d2b2b127b8bddafb6472",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.0"
+    },
+    "melos": {
+      "dependency": "direct dev",
+      "description": {
+        "name": "melos",
+        "sha256": "b40731f34d3aacb199641a9b4955e52a866b0b0bc93ffc5c8ff21bffc6593134",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "7.8.1"
+    },
     "menu_base": {
       "dependency": "transitive",
       "description": {
@@ -1433,15 +2279,35 @@
       "source": "hosted",
       "version": "0.1.1"
     },
+    "mesh_gradient": {
+      "dependency": "transitive",
+      "description": {
+        "name": "mesh_gradient",
+        "sha256": "3dc7a7195d90f164e69aa805f4dea876eee54aed6b271ee22ae792d7b9c1fedb",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.8"
+    },
     "meta": {
       "dependency": "transitive",
       "description": {
         "name": "meta",
-        "sha256": "e3641ec5d63ebf0d9b41bd43201a66e3fc79a65db5f61fc181f04cd27aab950c",
+        "sha256": "23f08335362185a5ea2ad3a4e597f1375e78bce8a040df5c600c8d3552ef2394",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.16.0"
+      "version": "1.17.0"
+    },
+    "mgrs_dart": {
+      "dependency": "transitive",
+      "description": {
+        "name": "mgrs_dart",
+        "sha256": "fb89ae62f05fa0bb90f70c31fc870bcbcfd516c843fb554452ab3396f78586f7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.0"
     },
     "mime": {
       "dependency": "transitive",
@@ -1453,76 +2319,301 @@
       "source": "hosted",
       "version": "2.0.0"
     },
-    "mocktail": {
-      "dependency": "direct dev",
+    "ml_linalg": {
+      "dependency": "transitive",
+      "description": {
+        "name": "ml_linalg",
+        "sha256": "abbbd506dc894f8b0394cf5c5d45aab45b7e2a89b86bba9c9b5b8a412b4bec5d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "13.12.6"
+    },
+    "mobile_ocr": {
+      "dependency": "transitive",
+      "description": {
+        "path": ".",
+        "ref": "bd1cce917e914690c00cc138b000b728742dde2b",
+        "resolved-ref": "bd1cce917e914690c00cc138b000b728742dde2b",
+        "url": "https://github.com/ente/mobile_ocr"
+      },
+      "source": "git",
+      "version": "1.0.0"
+    },
+    "mockito": {
+      "dependency": "transitive",
+      "description": {
+        "name": "mockito",
+        "sha256": "4feb43bc4eb6c03e832f5fcd637d1abb44b98f9cfa245c58e27382f58859f8f6",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.5.1"
+    },
+    "modal_bottom_sheet": {
+      "dependency": "transitive",
+      "description": {
+        "name": "modal_bottom_sheet",
+        "sha256": "eac66ef8cb0461bf069a38c5eb0fa728cee525a531a8304bd3f7b2185407c67e",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.0.0"
+    },
+    "motion_sensors": {
+      "dependency": "direct overridden",
+      "description": {
+        "path": ".",
+        "ref": "4b11d59f4bda152627f701070272f657f8358e67",
+        "resolved-ref": "4b11d59f4bda152627f701070272f657f8358e67",
+        "url": "https://github.com/deckerst/aves_panorama_motion_sensors.git"
+      },
+      "source": "git",
+      "version": "0.1.0"
+    },
+    "motionphoto": {
+      "dependency": "transitive",
+      "description": {
+        "path": ".",
+        "ref": "64e47a446bf3b64f012f2076481cebea51ca27cf",
+        "resolved-ref": "64e47a446bf3b64f012f2076481cebea51ca27cf",
+        "url": "https://github.com/ente/motionphoto.git"
+      },
+      "source": "git",
+      "version": "0.0.1"
+    },
+    "move_to_background": {
+      "dependency": "transitive",
+      "description": {
+        "path": ".",
+        "ref": "0cdfeed654d79636eff0c57110f3f6ad5801ba2f",
+        "resolved-ref": "0cdfeed654d79636eff0c57110f3f6ad5801ba2f",
+        "url": "https://github.com/ente/move_to_background.git"
+      },
+      "source": "git",
+      "version": "1.0.2"
+    },
+    "multicast_dns": {
+      "dependency": "transitive",
+      "description": {
+        "name": "multicast_dns",
+        "sha256": "134668a9605c747322d8c3eb0e89a4c0cbdedb29f8d2d5ae29d14daef724987b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.3.3+1"
+    },
+    "mustache_template": {
+      "dependency": "transitive",
+      "description": {
+        "name": "mustache_template",
+        "sha256": "544ff0b837836f5ad6b351e7a676ff7c2cad4fa412c465908aeb9358caddb6fc",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.4"
+    },
+    "mutex": {
+      "dependency": "transitive",
+      "description": {
+        "name": "mutex",
+        "sha256": "8827da25de792088eb33e572115a5eb0d61d61a3c01acbc8bcbe76ed78f1a1f2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.1.0"
+    },
+    "nanoid": {
+      "dependency": "transitive",
+      "description": {
+        "name": "nanoid",
+        "sha256": "be3f8752d9046c825df2f3914195151eb876f3ad64b9d833dd0b799b77b8759e",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.0"
+    },
+    "native_dio_adapter": {
+      "dependency": "transitive",
+      "description": {
+        "name": "native_dio_adapter",
+        "sha256": "9bbfa5221fd287eb063962bbe6534290e5f87933e576fac210149fb80253b89a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.5.1"
+    },
+    "native_video_player": {
+      "dependency": "transitive",
+      "description": {
+        "name": "native_video_player",
+        "sha256": "83c6672848c7d563734d2415e189713285020174eebd967cbbf22c6941c5833c",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.0.0"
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
+    "nm": {
+      "dependency": "transitive",
+      "description": {
+        "name": "nm",
+        "sha256": "2c9aae4127bdc8993206464fcc063611e0e36e72018696cd9631023a31b24254",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.5.0"
+    },
+    "node_preamble": {
+      "dependency": "transitive",
+      "description": {
+        "name": "node_preamble",
+        "sha256": "6e7eac89047ab8a8d26cf16127b5ed26de65209847630400f9aefd7cd5c730db",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.2"
+    },
+    "objective_c": {
+      "dependency": "transitive",
+      "description": {
+        "name": "objective_c",
+        "sha256": "6cb691c686fa2838c6deb34980d426145c2a5d537491cb83d463c33cdbc726ed",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "9.4.1"
+    },
+    "octo_image": {
+      "dependency": "transitive",
+      "description": {
+        "name": "octo_image",
+        "sha256": "34faa6639a78c7e3cbe79be6f9f96535867e879748ade7d17c9b1ae7536293bd",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.0"
+    },
+    "onnxruntime": {
+      "dependency": "transitive",
+      "description": {
+        "path": ".",
+        "ref": "212b2cab85647c6d2ffee213dc3b875ef2bf6504",
+        "resolved-ref": "212b2cab85647c6d2ffee213dc3b875ef2bf6504",
+        "url": "https://github.com/ente/onnxruntime.git"
+      },
+      "source": "git",
+      "version": "1.4.1"
+    },
+    "open_file": {
+      "dependency": "transitive",
+      "description": {
+        "name": "open_file",
+        "sha256": "b22decdae85b459eac24aeece48f33845c6f16d278a9c63d75c5355345ca236b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.5.11"
+    },
+    "open_file_android": {
+      "dependency": "transitive",
+      "description": {
+        "name": "open_file_android",
+        "sha256": "58141fcaece2f453a9684509a7275f231ac0e3d6ceb9a5e6de310a7dff9084aa",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.6"
+    },
+    "open_file_ios": {
+      "dependency": "transitive",
+      "description": {
+        "name": "open_file_ios",
+        "sha256": "a5acd07ba1f304f807a97acbcc489457e1ad0aadff43c467987dd9eef814098f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.4"
+    },
+    "open_file_linux": {
+      "dependency": "transitive",
+      "description": {
+        "name": "open_file_linux",
+        "sha256": "d189f799eecbb139c97f8bc7d303f9e720954fa4e0fa1b0b7294767e5f2d7550",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.5"
+    },
+    "open_file_mac": {
+      "dependency": "transitive",
       "description": {
-        "name": "mocktail",
-        "sha256": "890df3f9688106f25755f26b1c60589a92b3ab91a22b8b224947ad041bf172d8",
+        "name": "open_file_mac",
+        "sha256": "cd293f6750de6438ab2390513c99128ade8c974825d4d8128886d1cda8c64d01",
         "url": "https://pub.dev"
       },
       "source": "hosted",
       "version": "1.0.4"
     },
-    "modal_bottom_sheet": {
-      "dependency": "direct main",
+    "open_file_platform_interface": {
+      "dependency": "transitive",
       "description": {
-        "name": "modal_bottom_sheet",
-        "sha256": "eac66ef8cb0461bf069a38c5eb0fa728cee525a531a8304bd3f7b2185407c67e",
+        "name": "open_file_platform_interface",
+        "sha256": "101b424ca359632699a7e1213e83d025722ab668b9fd1412338221bf9b0e5757",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.0"
-    },
-    "move_to_background": {
-      "dependency": "direct main",
-      "description": {
-        "path": ".",
-        "ref": "v2-only",
-        "resolved-ref": "0cdfeed654d79636eff0c57110f3f6ad5801ba2f",
-        "url": "https://github.com/ente-io/move_to_background.git"
-      },
-      "source": "git",
-      "version": "1.0.2"
+      "version": "1.0.3"
     },
-    "native_dio_adapter": {
-      "dependency": "direct main",
+    "open_file_web": {
+      "dependency": "transitive",
       "description": {
-        "name": "native_dio_adapter",
-        "sha256": "7420bc9517b2abe09810199a19924617b45690a44ecfb0616ac9babc11875c03",
+        "name": "open_file_web",
+        "sha256": "e3dbc9584856283dcb30aef5720558b90f88036360bd078e494ab80a80130c4f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.0"
+      "version": "0.0.4"
     },
-    "nm": {
+    "open_file_windows": {
       "dependency": "transitive",
       "description": {
-        "name": "nm",
-        "sha256": "2c9aae4127bdc8993206464fcc063611e0e36e72018696cd9631023a31b24254",
+        "name": "open_file_windows",
+        "sha256": "d26c31ddf935a94a1a3aa43a23f4fff8a5ff4eea395fe7a8cb819cf55431c875",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.0"
+      "version": "0.0.3"
     },
-    "objective_c": {
+    "open_mail_app": {
       "dependency": "transitive",
       "description": {
-        "name": "objective_c",
-        "sha256": "9f034ba1eeca53ddb339bc8f4813cb07336a849cd735559b60cdc068ecce2dc7",
-        "url": "https://pub.dev"
+        "path": ".",
+        "ref": "13c0244db82b386ad1a53b2451bdfda8d2687cb6",
+        "resolved-ref": "13c0244db82b386ad1a53b2451bdfda8d2687cb6",
+        "url": "https://github.com/ente/open-mail-app-flutter.git"
       },
-      "source": "hosted",
-      "version": "7.1.0"
+      "source": "git",
+      "version": "0.4.4"
     },
     "otp": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "otp",
-        "sha256": "fcb7f21e30c4cd80a0a982c27a9b75151cc1fe3d8f7ee680673c090171b1ad55",
+        "sha256": "998e73b5cd831a13fa654cf2cbb169d027f74b4928853ff26aa9311ead66ed7c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.4"
+      "version": "3.2.0"
     },
     "package_config": {
       "dependency": "transitive",
@@ -1535,27 +2626,38 @@
       "version": "2.2.0"
     },
     "package_info_plus": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "package_info_plus",
-        "sha256": "7976bfe4c583170d6cdc7077e3237560b364149fcd268b5f53d95a991963b191",
+        "sha256": "16eee997588c60225bda0488b6dcfac69280a6b7a3cf02c741895dd370a02968",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.3.0"
+      "version": "8.3.1"
     },
     "package_info_plus_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "package_info_plus_platform_interface",
-        "sha256": "6c935fb612dff8e3cc9632c2b301720c77450a126114126ffaafe28d2e87956c",
+        "sha256": "202a487f08836a592a6bd4f901ac69b3a8f146af552bbd14407b6b41e1c3f086",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.0"
+      "version": "3.2.1"
+    },
+    "panorama": {
+      "dependency": "transitive",
+      "description": {
+        "path": ".",
+        "ref": "d7bf958d045ce5c06080aaa39074546f46f064d1",
+        "resolved-ref": "d7bf958d045ce5c06080aaa39074546f46f064d1",
+        "url": "https://github.com/ente/panorama_blur.git"
+      },
+      "source": "git",
+      "version": "0.4.1"
     },
     "password_strength": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "password_strength",
         "sha256": "0e51e3d864e37873a1347e658147f88b66e141ee36c58e19828dc5637961e1ce",
@@ -1565,7 +2667,7 @@
       "version": "0.2.0"
     },
     "path": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "path",
         "sha256": "75cca69d1490965be98c73ceaea117e8a04dd21217b37b292c9ddbec0d955bc5",
@@ -1585,7 +2687,7 @@
       "version": "1.1.0"
     },
     "path_provider": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "path_provider",
         "sha256": "50c5dd5b6e1aaf6fb3a78b33f6aa3afca52bf903a8a5298f53101fdaee55bbcd",
@@ -1598,41 +2700,41 @@
       "dependency": "transitive",
       "description": {
         "name": "path_provider_android",
-        "sha256": "d0d310befe2c8ab9e7f393288ccbb11b60c019c6b5afc21973eeee4dda2b35e9",
+        "sha256": "149441ca6e4f38193b2e004c0ca6376a3d11f51fa5a77552d8bd4d2b0c0912ba",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.17"
+      "version": "2.2.23"
     },
     "path_provider_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "path_provider_foundation",
-        "sha256": "4843174df4d288f5e29185bd6e72a6fbdf5a4a4602717eed565497429f179942",
+        "sha256": "2a376b7d6392d80cd3705782d2caa734ca4727776db0b6ec36ef3f1855197699",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.1"
+      "version": "2.6.0"
     },
     "path_provider_linux": {
       "dependency": "transitive",
       "description": {
         "name": "path_provider_linux",
-        "sha256": "f7a1fe3a634fe7734c8d3f2766ad746ae2a2884abe22e241a8b301bf5cac3279",
+        "sha256": "58c2005f147315b11e9b4a7bc889cd5203e250cba8e3f012dae259b4972b5c16",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.1"
+      "version": "2.2.2"
     },
     "path_provider_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "path_provider_platform_interface",
-        "sha256": "88f5779f72ba699763fa3a3b06aa4bf6de76c8e5de842cf6f29e2e06476c2334",
+        "sha256": "484838772624c3a4b94f1e44a3e19897fee738f2d5c4ce448443b0417f7c9dda",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.2"
+      "version": "2.1.3"
     },
     "path_provider_windows": {
       "dependency": "transitive",
@@ -1644,25 +2746,125 @@
       "source": "hosted",
       "version": "2.3.0"
     },
+    "pdf": {
+      "dependency": "transitive",
+      "description": {
+        "name": "pdf",
+        "sha256": "28eacad99bffcce2e05bba24e50153890ad0255294f4dd78a17075a2ba5c8416",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.11.3"
+    },
+    "permission_handler": {
+      "dependency": "transitive",
+      "description": {
+        "name": "permission_handler",
+        "sha256": "bc917da36261b00137bbc8896bf1482169cd76f866282368948f032c8c1caae1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "12.0.1"
+    },
+    "permission_handler_android": {
+      "dependency": "transitive",
+      "description": {
+        "name": "permission_handler_android",
+        "sha256": "1e3bc410ca1bf84662104b100eb126e066cb55791b7451307f9708d4007350e6",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "13.0.1"
+    },
+    "permission_handler_apple": {
+      "dependency": "transitive",
+      "description": {
+        "name": "permission_handler_apple",
+        "sha256": "79dfa1df734798aa3cfdad166d3a3698c206d8813de13516ea1071b5d7e2f420",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "9.4.10"
+    },
+    "permission_handler_html": {
+      "dependency": "transitive",
+      "description": {
+        "name": "permission_handler_html",
+        "sha256": "38f000e83355abb3392140f6bc3030660cfaef189e1f87824facb76300b4ff24",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.3+5"
+    },
+    "permission_handler_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "permission_handler_platform_interface",
+        "sha256": "eb99b295153abce5d683cac8c02e22faab63e50679b937fa1bf67d58bb282878",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.3.0"
+    },
+    "permission_handler_windows": {
+      "dependency": "transitive",
+      "description": {
+        "name": "permission_handler_windows",
+        "sha256": "1a790728016f79a41216d88672dbc5df30e686e811ad4e698bfc51f76ad91f1e",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.1"
+    },
     "petitparser": {
       "dependency": "transitive",
       "description": {
         "name": "petitparser",
-        "sha256": "07c8f0b1913bcde1ff0d26e57ace2f3012ccbf2b204e070290dad3bb22797646",
+        "sha256": "91bd59303e9f769f108f8df05e371341b15d59e995e6806aefab827b58336675",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.1.0"
+      "version": "7.0.2"
+    },
+    "photo_manager": {
+      "dependency": "transitive",
+      "description": {
+        "name": "photo_manager",
+        "sha256": "a0d9a7a9bc35eda02d33766412bde6d883a8b0acb86bbe37dac5f691a0894e8a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.7.1"
+    },
+    "photo_manager_image_provider": {
+      "dependency": "transitive",
+      "description": {
+        "name": "photo_manager_image_provider",
+        "sha256": "b6015b67b32f345f57cf32c126f871bced2501236c405aafaefa885f7c821e4f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.2.0"
+    },
+    "photo_view": {
+      "dependency": "transitive",
+      "description": {
+        "name": "photo_view",
+        "sha256": "1fc3d970a91295fbd1364296575f854c9863f225505c28c46e0a03e48960c75e",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.15.0"
     },
     "pinput": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "pinput",
-        "sha256": "8a73be426a91fefec90a7f130763ca39772d547e92f19a827cf4aa02e323d35a",
+        "sha256": "c41f42ee301505ae2375ec32871c985d3717bf8aee845620465b286e0140aad2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.0.1"
+      "version": "5.0.2"
     },
     "platform": {
       "dependency": "transitive",
@@ -1685,7 +2887,7 @@
       "version": "2.1.8"
     },
     "pointycastle": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "pointycastle",
         "sha256": "4be0097fcf3fd3e8449e53730c631200ebc7b88016acecab2b0da2f0149222fe",
@@ -1694,45 +2896,106 @@
       "source": "hosted",
       "version": "3.9.1"
     },
+    "polylabel": {
+      "dependency": "transitive",
+      "description": {
+        "name": "polylabel",
+        "sha256": "41b9099afb2aa6c1730bdd8a0fab1400d287694ec7615dd8516935fa3144214b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.1"
+    },
     "pool": {
       "dependency": "transitive",
       "description": {
         "name": "pool",
-        "sha256": "20fe868b6314b322ea036ba325e6fc0711a22948856475e2c2b6306e8ab39c2a",
+        "sha256": "978783255c543aa3586a1b3c21f6e9d720eb315376a915872c61ef8b5c20177d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.5.1"
+      "version": "1.5.2"
     },
     "posix": {
       "dependency": "transitive",
       "description": {
         "name": "posix",
-        "sha256": "6323a5b0fa688b6a010df4905a56b00181479e6d10534cecfecede2aa55add61",
+        "sha256": "185ef7606574f789b40f289c233efa52e96dead518aed988e040a10737febb07",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.0.3"
+      "version": "6.5.0"
+    },
+    "pretty_qr_code": {
+      "dependency": "transitive",
+      "description": {
+        "path": ".",
+        "ref": "80ebafb9c99ac22520092b008579013d2fcffbe1",
+        "resolved-ref": "80ebafb9c99ac22520092b008579013d2fcffbe1",
+        "url": "https://github.com/ente/flutter_pretty_qr_fork"
+      },
+      "source": "git",
+      "version": "3.5.0"
     },
-    "privacy_screen": {
-      "dependency": "direct main",
+    "pro_image_editor": {
+      "dependency": "transitive",
+      "description": {
+        "name": "pro_image_editor",
+        "sha256": "d0cc9516c52e775de4b02ece96f69dd9c5eebf1f9c3060ecec9a58042038f786",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "11.23.0"
+    },
+    "process": {
+      "dependency": "transitive",
+      "description": {
+        "name": "process",
+        "sha256": "c6248e4526673988586e8c00bb22a49210c258dc91df5227d5da9748ecf79744",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.0.5"
+    },
+    "proj4dart": {
+      "dependency": "transitive",
+      "description": {
+        "name": "proj4dart",
+        "sha256": "c8a659ac9b6864aa47c171e78d41bbe6f5e1d7bd790a5814249e6b68bc44324e",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.0"
+    },
+    "prompts": {
+      "dependency": "transitive",
       "description": {
-        "name": "privacy_screen",
-        "sha256": "2856e3a3ed082061a5cd2a1518f1ce6367c55916fb75e5db72e5983033a1ca54",
+        "name": "prompts",
+        "sha256": "3773b845e85a849f01e793c4fc18a45d52d7783b4cb6c0569fad19f9d0a774a1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.8"
+      "version": "2.0.0"
     },
     "protobuf": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "protobuf",
-        "sha256": "579fe5557eae58e3adca2e999e38f02441d8aa908703854a9e0a0f47fa857731",
+        "sha256": "de9c9eb2c33f8e933a42932fe1dc504800ca45ebc3d673e6ed7f39754ee4053e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.0"
+      "version": "4.2.0"
+    },
+    "provider": {
+      "dependency": "transitive",
+      "description": {
+        "name": "provider",
+        "sha256": "4e82183fa20e5ca25703ead7e05de9e4cceed1fbd1eadc1ac3cb6f565a09f272",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "6.1.5+1"
     },
     "pub_semver": {
       "dependency": "transitive",
@@ -1744,6 +3007,16 @@
       "source": "hosted",
       "version": "2.2.0"
     },
+    "pub_updater": {
+      "dependency": "transitive",
+      "description": {
+        "name": "pub_updater",
+        "sha256": "739a0161d73a6974c0675b864fb0cf5147305f7b077b7f03a58fa7a9ab3e7e7d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.5.0"
+    },
     "pubspec_parse": {
       "dependency": "transitive",
       "description": {
@@ -1764,108 +3037,179 @@
       "source": "hosted",
       "version": "3.0.2"
     },
-    "qr_code_scanner": {
-      "dependency": "direct main",
+    "qr_flutter": {
+      "dependency": "transitive",
+      "description": {
+        "name": "qr_flutter",
+        "sha256": "5095f0fc6e3f71d08adef8feccc8cea4f12eec18a2e31c2e8d82cb6019f4b097",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.1.0"
+    },
+    "quiver": {
+      "dependency": "transitive",
+      "description": {
+        "name": "quiver",
+        "sha256": "ea0b925899e64ecdfbf9c7becb60d5b50e706ade44a85b2363be2a22d88117d2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.2.2"
+    },
+    "random_access_source": {
+      "dependency": "transitive",
+      "description": {
+        "name": "random_access_source",
+        "sha256": "2cb3578e3027d6f7e44a66ec9bf72f5e0b73e9c0e62f4768977a0ed962d08be7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.2.1"
+    },
+    "receive_sharing_intent": {
+      "dependency": "transitive",
       "description": {
         "path": ".",
-        "ref": "a2d31633d4744f72ada87cfa85d221358ab082af",
-        "resolved-ref": "a2d31633d4744f72ada87cfa85d221358ab082af",
-        "url": "https://github.com/juliuscanute/qr_code_scanner"
+        "ref": "2cea396843cd3ab1b5ec4334be4233864637874e",
+        "resolved-ref": "2cea396843cd3ab1b5ec4334be4233864637874e",
+        "url": "https://github.com/KasemJaffer/receive_sharing_intent.git"
       },
       "source": "git",
-      "version": "1.0.0"
+      "version": "1.8.1"
     },
-    "qr_flutter": {
-      "dependency": "direct main",
+    "record_use": {
+      "dependency": "transitive",
       "description": {
-        "name": "qr_flutter",
-        "sha256": "5095f0fc6e3f71d08adef8feccc8cea4f12eec18a2e31c2e8d82cb6019f4b097",
+        "name": "record_use",
+        "sha256": "2551bd8eecfe95d14ae75f6021ad0248be5c27f138c2ec12fcb52b500b3ba1ed",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.0"
+      "version": "0.6.0"
+    },
+    "rive": {
+      "dependency": "transitive",
+      "description": {
+        "name": "rive",
+        "sha256": "20d91e17b1bae5f4030d252336227f990782c942cb44e41685a13ae5f885e641",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.14.0-dev.13"
+    },
+    "rive_native": {
+      "dependency": "transitive",
+      "description": {
+        "name": "rive_native",
+        "sha256": "1b65b473939b008feb30c1f43785996063cefaf4ceddfa1a2ffe6051201e8d3a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.16"
+    },
+    "rxdart": {
+      "dependency": "transitive",
+      "description": {
+        "name": "rxdart",
+        "sha256": "5c3004a4a8dbb94bd4bf5412a4def4acdaa12e12f269737a5751369e12d1a962",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.28.0"
     },
     "saf_stream": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "saf_stream",
-        "sha256": "c05449997698c481a03e428162a999f93b1ee1bcc0349d651899a59f7b10230a",
+        "sha256": "6fa5179bf5c8f5f99b183286df6236b23de33c1e874d69ce1fe565a63f95f62b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.12.3"
+      "version": "2.0.0"
     },
     "saf_util": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "saf_util",
-        "sha256": "219f983e5f17b28998335158cdc97add9d52af9884e38b5a43f10dcc070510ec",
+        "sha256": "0cf5fc462fc7e466e1d5608dd5a331d88d6dd6c7b01f62a305aaf469bf3309ea",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.11.0"
+      "version": "2.0.0"
     },
-    "scoped_dir_access": {
-      "dependency": "direct main",
+    "safe_local_storage": {
+      "dependency": "transitive",
       "description": {
-        "path": "../../packages/scoped_dir_access",
-        "relative": true
+        "name": "safe_local_storage",
+        "sha256": "7483b3d5e8976f0bd263647c03b96131ee8e43f48b56fa8a8ec459e8515d74b0",
+        "url": "https://pub.dev"
       },
-      "source": "path",
-      "version": "1.0.0"
+      "source": "hosted",
+      "version": "2.0.4"
     },
     "screen_retriever": {
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever",
-        "sha256": "570dbc8e4f70bac451e0efc9c9bb19fa2d6799a11e6ef04f946d7886d2e23d0c",
+        "sha256": "42cc3b402a0f67d2455a0d067553d0f13453f6a008d98eababf8b63958d506bd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.0"
+      "version": "0.2.1"
     },
     "screen_retriever_linux": {
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever_linux",
-        "sha256": "f7f8120c92ef0784e58491ab664d01efda79a922b025ff286e29aa123ea3dd18",
+        "sha256": "2a476f1a5538065bc5badf376cfdc83d6ecf07d77eb2391b9c2bff5a76970048",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.0"
+      "version": "0.2.1"
     },
     "screen_retriever_macos": {
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever_macos",
-        "sha256": "71f956e65c97315dd661d71f828708bd97b6d358e776f1a30d5aa7d22d78a149",
+        "sha256": "b5abb900fcb86614ff10b738b34e37b9e1d03b0447280668e2bc8a98bdc7bd59",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.0"
+      "version": "0.2.1"
     },
     "screen_retriever_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever_platform_interface",
-        "sha256": "ee197f4581ff0d5608587819af40490748e1e39e648d7680ecf95c05197240c0",
+        "sha256": "3af22d926bedf20c2caa308eea376776451a3af125919ce072e56525fded8901",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.0"
+      "version": "0.2.1"
     },
     "screen_retriever_windows": {
       "dependency": "transitive",
       "description": {
         "name": "screen_retriever_windows",
-        "sha256": "449ee257f03ca98a57288ee526a301a430a344a161f9202b4fcc38576716fe13",
+        "sha256": "c44b38a4c4bab34af259180a70a4eee1e29384e7b82e627c9faa68afcdab2e73",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.0"
+      "version": "0.2.1"
+    },
+    "scrollable_positioned_list": {
+      "dependency": "transitive",
+      "description": {
+        "name": "scrollable_positioned_list",
+        "sha256": "1b54d5f1329a1e263269abc9e2543d90806131aa14fe7c6062a8054d57249287",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.3.8"
     },
     "sentry": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "sentry",
         "sha256": "599701ca0693a74da361bc780b0752e1abc98226cf5095f6b069648116c896bb",
@@ -1875,7 +3219,7 @@
       "version": "8.14.2"
     },
     "sentry_flutter": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "sentry_flutter",
         "sha256": "5ba2cf40646a77d113b37a07bd69f61bb3ec8a73cbabe5537b05a7c89d2656f8",
@@ -1885,27 +3229,27 @@
       "version": "8.14.2"
     },
     "share_plus": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "share_plus",
-        "sha256": "b2961506569e28948d75ec346c28775bb111986bb69dc6a20754a457e3d97fa0",
+        "sha256": "d7dc0630a923883c6328ca31b89aa682bacbf2f8304162d29f7c6aaff03a27a1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.0.0"
+      "version": "11.1.0"
     },
     "share_plus_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "share_plus_platform_interface",
-        "sha256": "1032d392bc5d2095a77447a805aa3f804d2ae6a4d5eef5e6ebb3bd94c1bc19ef",
+        "sha256": "88023e53a13429bd65d8e85e11a9b484f49d4c190abbd96c7932b74d6927cc9a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.0.0"
+      "version": "6.1.0"
     },
     "shared_preferences": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "shared_preferences",
         "sha256": "6e8bf70b7fef813df4e9a36f658ac46d107db4b4cfe1048b477d4e453a8159f5",
@@ -1918,21 +3262,21 @@
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_android",
-        "sha256": "20cbd561f743a342c76c151d6ddb93a9ce6005751e7aa458baad3858bfbfb6ac",
+        "sha256": "e8d4762b1e2e8578fc4d0fd548cebf24afd24f49719c08974df92834565e2c53",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.10"
+      "version": "2.4.23"
     },
     "shared_preferences_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_foundation",
-        "sha256": "6a52cfcdaeac77cad8c97b539ff688ccfc458c007b4db12be584fbe5c0e49e03",
+        "sha256": "4e7eaffc2b17ba398759f1151415869a34771ba11ebbccd1b0145472a619a64f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.4"
+      "version": "2.5.6"
     },
     "shared_preferences_linux": {
       "dependency": "transitive",
@@ -1948,11 +3292,11 @@
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_platform_interface",
-        "sha256": "57cbf196c486bc2cf1f02b85784932c6094376284b3ad5779d1b1c6c6a816b80",
+        "sha256": "649dc798a33931919ea356c4305c2d1f81619ea6e92244070b520187b5140ef9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.1"
+      "version": "2.4.2"
     },
     "shared_preferences_web": {
       "dependency": "transitive",
@@ -1982,7 +3326,27 @@
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.2"
+      "version": "1.4.2"
+    },
+    "shelf_packages_handler": {
+      "dependency": "transitive",
+      "description": {
+        "name": "shelf_packages_handler",
+        "sha256": "89f967eca29607c933ba9571d838be31d67f53f6e4ee15147d5dc2934fee1b1e",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.0.2"
+    },
+    "shelf_static": {
+      "dependency": "transitive",
+      "description": {
+        "name": "shelf_static",
+        "sha256": "c87c3875f91262785dade62d135760c2c69cb217ac759485334c5857ad89f6e3",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.3"
     },
     "shelf_web_socket": {
       "dependency": "transitive",
@@ -2014,51 +3378,71 @@
       "dependency": "transitive",
       "description": {
         "name": "sodium",
-        "sha256": "d9830a388e37c82891888e64cfd4c6764fa3ac716bed80ac6eab89ee42c3cd76",
+        "sha256": "515b86c186f4caca49051caf858d878ca7cc4ff4542411e9febb50654eac8a62",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.1+1"
+      "version": "3.4.6"
     },
     "sodium_libs": {
       "dependency": "transitive",
       "description": {
         "name": "sodium_libs",
-        "sha256": "aa764acd6ccc6113e119c2d99471aeeb4637a9a501639549b297d3a143ff49b3",
+        "sha256": "f3f9c516b4183226b7a08ca43a765ebc9e02cfd92e46e8a6cc490f98ffe73052",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.1+6"
+      "version": "3.4.6+4"
     },
     "source_gen": {
       "dependency": "transitive",
       "description": {
         "name": "source_gen",
-        "sha256": "35c8150ece9e8c8d263337a265153c3329667640850b9304861faea59fc98f6b",
+        "sha256": "ec37cc0e6694374cbef59ed79685572c870a54ede6fa30a3e420feb3adffea02",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "4.2.3"
     },
     "source_helper": {
       "dependency": "transitive",
       "description": {
         "name": "source_helper",
-        "sha256": "4f81479fe5194a622cdd1713fe1ecb683a6e6c85cd8cec8e2e35ee5ab3fdf2a1",
+        "sha256": "6a3c6cc82073a8797f8c4dc4572146114a39652851c157db37e964d9c7038723",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.8"
+    },
+    "source_map_stack_trace": {
+      "dependency": "transitive",
+      "description": {
+        "name": "source_map_stack_trace",
+        "sha256": "c0713a43e323c3302c2abe2a1cc89aa057a387101ebd280371d6a6c9fa68516b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.2"
+    },
+    "source_maps": {
+      "dependency": "transitive",
+      "description": {
+        "name": "source_maps",
+        "sha256": "190222579a448b03896e0ca6eca5998fa810fda630c1d65e2f78b3f638f54812",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.6"
+      "version": "0.10.13"
     },
     "source_span": {
       "dependency": "transitive",
       "description": {
         "name": "source_span",
-        "sha256": "254ee5351d6cb365c859e20ee823c3bb479bf4a293c22d17a9f1bf144ce86f7c",
+        "sha256": "56a02f1f4cd1a2d96303c0144c93bd6d909eea6bee6bf5a0e0b685edbd4c47ab",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.10.1"
+      "version": "1.10.2"
     },
     "sprintf": {
       "dependency": "transitive",
@@ -2071,7 +3455,7 @@
       "version": "7.0.0"
     },
     "sqflite": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "sqflite",
         "sha256": "e2297b1da52f127bc7a3da11439985d9b536f75070f3325e62ada69a5c585d03",
@@ -2084,31 +3468,31 @@
       "dependency": "transitive",
       "description": {
         "name": "sqflite_android",
-        "sha256": "2b3070c5fa881839f8b402ee4a39c1b4d561704d4ebbbcfb808a119bc2a1701b",
+        "sha256": "881e28efdcc9950fd8e9bb42713dcf1103e62a2e7168f23c9338d82db13dec40",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.1"
+      "version": "2.4.2+3"
     },
     "sqflite_common": {
       "dependency": "transitive",
       "description": {
         "name": "sqflite_common",
-        "sha256": "84731e8bfd8303a3389903e01fb2141b6e59b5973cacbb0929021df08dddbe8b",
+        "sha256": "1581ffbf7a0e333b380d6a30737d78516b826cb35beb7fb0bf8a3ea0c678b465",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.5"
+      "version": "2.5.8"
     },
     "sqflite_common_ffi": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "sqflite_common_ffi",
-        "sha256": "9faa2fedc5385ef238ce772589f7718c24cdddd27419b609bb9c6f703ea27988",
+        "sha256": "8d7b8749a516cbf6e9057f9b480b716ad14fc4f3d3873ca6938919cc626d9025",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.6"
+      "version": "2.3.7+1"
     },
     "sqflite_darwin": {
       "dependency": "transitive",
@@ -2120,6 +3504,16 @@
       "source": "hosted",
       "version": "2.4.2"
     },
+    "sqflite_migration": {
+      "dependency": "transitive",
+      "description": {
+        "name": "sqflite_migration",
+        "sha256": "8134886ceaa738c0b7a014cf6115817d6abb0598a7435b18815c25c0d5cffdd0",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.3.0"
+    },
     "sqflite_platform_interface": {
       "dependency": "transitive",
       "description": {
@@ -2131,24 +3525,44 @@
       "version": "2.4.0"
     },
     "sqlite3": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "sqlite3",
-        "sha256": "c0503c69b44d5714e6abbf4c1f51a3c3cc42b75ce785f44404765e4635481d38",
+        "sha256": "3145bd74dcdb4fd6f5c6dda4d4e4490a8087d7f286a14dee5d37087290f0f8a2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.7.6"
+      "version": "2.9.4"
     },
     "sqlite3_flutter_libs": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "sqlite3_flutter_libs",
-        "sha256": "e07232b998755fe795655c56d1f5426e0190c9c435e1752d39e7b1cd33699c71",
+        "sha256": "1e800ebe7f85a80a66adacaa6febe4d5f4d8b75f244e9838a27cb2ffc7aec08d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.5.41"
+    },
+    "sqlite3_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "sqlite3_web",
+        "sha256": "0f6ebcb4992d1892ac5c8b5ecd22a458ab9c5eb6428b11ae5ecb5d63545844da",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.3.2"
+    },
+    "sqlite_async": {
+      "dependency": "transitive",
+      "description": {
+        "name": "sqlite_async",
+        "sha256": "9332aedd311a19dd215dcb55729bc68dc587dc7655b569ab8819b68ee0be0082",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.34"
+      "version": "0.11.7"
     },
     "stack_trace": {
       "dependency": "transitive",
@@ -2161,7 +3575,7 @@
       "version": "1.12.1"
     },
     "steam_totp": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "steam_totp",
         "sha256": "f47163df9be533024cecb97ca9bb1f29bb5575409a22fe4acdd9d70288d38d0d",
@@ -2171,7 +3585,7 @@
       "version": "0.0.2"
     },
     "step_progress_indicator": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "step_progress_indicator",
         "sha256": "b51bb1fcfc78454359f0658c5a2c21548c3825ebf76e826308e9ca10f383bbb8",
@@ -2211,7 +3625,7 @@
       "version": "1.4.1"
     },
     "styled_text": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "styled_text",
         "sha256": "fd624172cf629751b4f171dd0ecf9acf02a06df3f8a81bb56c0caa4f1df706c3",
@@ -2220,15 +3634,35 @@
       "source": "hosted",
       "version": "8.1.0"
     },
+    "sync_http": {
+      "dependency": "transitive",
+      "description": {
+        "name": "sync_http",
+        "sha256": "7f0cd72eca000d2e026bcd6f990b81d0ca06022ef4e32fb257b30d3d1014a961",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.3.1"
+    },
     "synchronized": {
       "dependency": "transitive",
       "description": {
         "name": "synchronized",
-        "sha256": "0669c70faae6270521ee4f05bffd2919892d42d1276e6c495be80174b6bc0ef6",
+        "sha256": "c254ade258ec8282947a0acbbc90b9575b4f19673533ee46f2f6e9b3aeefd7c0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.3.1"
+      "version": "3.4.0"
+    },
+    "system_info_plus": {
+      "dependency": "transitive",
+      "description": {
+        "name": "system_info_plus",
+        "sha256": "df94187e95527f9cb459e6a9f6e0b1ea20c157d8029bc233de34b3c1e17e1c48",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.6"
     },
     "term_glyph": {
       "dependency": "transitive",
@@ -2240,48 +3674,88 @@
       "source": "hosted",
       "version": "1.2.2"
     },
+    "test": {
+      "dependency": "transitive",
+      "description": {
+        "name": "test",
+        "sha256": "75906bf273541b676716d1ca7627a17e4c4070a3a16272b7a3dc7da3b9f3f6b7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.26.3"
+    },
     "test_api": {
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "fb31f383e2ee25fbbfe06b40fe21e1e458d14080e3c67e7ba0acfde4df4e0bbd",
+        "sha256": "ab2726c1a94d3176a45960b6234466ec367179b87dd74f1611adb1f3b5fb9d55",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.7.7"
+    },
+    "test_core": {
+      "dependency": "transitive",
+      "description": {
+        "name": "test_core",
+        "sha256": "0cc24b5ff94b38d2ae73e1eb43cc302b77964fbf67abad1e296025b78deb53d0",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.6.12"
+    },
+    "thermal": {
+      "dependency": "transitive",
+      "description": {
+        "name": "thermal",
+        "sha256": "c6275ebc609e75f1bbbfc354d56d6c559a0c6045a06a8e8c3939c03306a07e18",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.11"
+    },
+    "timeago": {
+      "dependency": "transitive",
+      "description": {
+        "name": "timeago",
+        "sha256": "b05159406a97e1cbb2b9ee4faa9fb096fe0e2dfcd8b08fcd2a00553450d3422e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.4"
+      "version": "3.7.1"
     },
     "timezone": {
       "dependency": "transitive",
       "description": {
         "name": "timezone",
-        "sha256": "2236ec079a174ce07434e89fcd3fcda430025eb7692244139a9cf54fdcf1fc7d",
+        "sha256": "dd14a3b83cfd7cb19e7888f1cbc20f258b8d71b54c06f79ac585f14093a287d1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.4"
+      "version": "0.10.1"
     },
-    "timing": {
+    "transparent_image": {
       "dependency": "transitive",
       "description": {
-        "name": "timing",
-        "sha256": "62ee18aca144e4a9f29d212f5a4c6a053be252b895ab14b5821996cff4ed90fe",
+        "name": "transparent_image",
+        "sha256": "e8991d955a2094e197ca24c645efec2faf4285772a4746126ca12875e54ca02f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.2"
+      "version": "2.0.1"
     },
     "tray_manager": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "tray_manager",
-        "sha256": "ad18c4cd73003097d182884bacb0578ad2865f3ab842a0ad00f6d043ed49eaf0",
+        "sha256": "c5fd83b0ae4d80be6eaedfad87aaefab8787b333b8ebd064b0e442a81006035b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.0"
+      "version": "0.5.2"
     },
     "tuple": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "tuple",
         "sha256": "a97ce2013f240b2f3807bcbaf218765b6f301c3eff91092bcfa23a039e7dd151",
@@ -2310,15 +3784,25 @@
       "source": "hosted",
       "version": "1.4.1"
     },
+    "unicode": {
+      "dependency": "transitive",
+      "description": {
+        "name": "unicode",
+        "sha256": "0f69e46593d65245774d4f17125c6084d2c20b4e473a983f6e21b7d7762218f1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.3.1"
+    },
     "universal_io": {
       "dependency": "transitive",
       "description": {
         "name": "universal_io",
-        "sha256": "1722b2dcc462b4b2f3ee7d188dad008b6eb4c40bbd03a3de451d82c78bba9aad",
+        "sha256": "f63cbc48103236abf48e345e07a03ce5757ea86285ed313a6a032596ed9301e2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.2"
+      "version": "2.3.1"
     },
     "universal_platform": {
       "dependency": "transitive",
@@ -2330,8 +3814,18 @@
       "source": "hosted",
       "version": "1.1.0"
     },
+    "uri_parser": {
+      "dependency": "transitive",
+      "description": {
+        "name": "uri_parser",
+        "sha256": "051c62e5f693de98ca9f130ee707f8916e2266945565926be3ff20659f7853ce",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.0.2"
+    },
     "url_launcher": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "url_launcher",
         "sha256": "f6a7e5c4835bb4e3026a04793a4199ca2d14c739ec378fdfe23fc8075d0439f8",
@@ -2344,41 +3838,41 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_android",
-        "sha256": "8582d7f6fe14d2652b4c45c9b6c14c0b678c2af2d083a11b604caeba51930d79",
+        "sha256": "17bc677f0b301615530dd1d67e0a9828cafa2d0b6b6eae4cd3679b7eac4a273c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.16"
+      "version": "6.3.30"
     },
     "url_launcher_ios": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "url_launcher_ios",
-        "sha256": "7f2022359d4c099eea7df3fdf739f7d3d3b9faf3166fb1dd390775176e0b76cb",
+        "sha256": "580fe5dfb51671ae38191d316e027f6b76272b026370708c2d898799750a02b0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.3"
+      "version": "6.4.1"
     },
     "url_launcher_linux": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_linux",
-        "sha256": "4e9ba368772369e3e08f231d2301b4ef72b9ff87c31192ef471b380ef29a4935",
+        "sha256": "d5e14138b3bc193a0f63c10a53c94b91d399df0512b1f29b94a043db7482384a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.1"
+      "version": "3.2.2"
     },
     "url_launcher_macos": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_macos",
-        "sha256": "17ba2000b847f334f16626a574c702b196723af2a289e7a93ffcb79acff855c2",
+        "sha256": "368adf46f71ad3c21b8f06614adb38346f193f3a59ba8fe9a2fd74133070ba18",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.2"
+      "version": "3.2.5"
     },
     "url_launcher_platform_interface": {
       "dependency": "transitive",
@@ -2394,41 +3888,41 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_web",
-        "sha256": "4bd2b7b4dc4d4d0b94e5babfffbca8eac1a126c7f3d6ecbc1a11013faa3abba2",
+        "sha256": "85c81589622fbc87c1c683aaea164d3604a7777495a79d91e39ffcdec39ddb34",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.1"
+      "version": "2.4.3"
     },
     "url_launcher_windows": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_windows",
-        "sha256": "3284b6d2ac454cf34f114e1d3319866fdd1e19cdc329999057e44ffe936cfa77",
+        "sha256": "712c70ab1b99744ff066053cbe3e80c73332b38d46e5e945c98689b2e66fc15f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.4"
+      "version": "3.1.5"
     },
     "uuid": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "uuid",
-        "sha256": "a5be9ef6618a7ac1e964353ef476418026db906c4facdedaa299b7a2e71690ff",
+        "sha256": "1fef9e8e11e2991bb773070d4656b7bd5d850967a2456cfc83cf47925ba79489",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.5.1"
+      "version": "4.5.3"
     },
     "vector_graphics": {
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics",
-        "sha256": "a4f059dc26fc8295b5921376600a194c4ec7d55e72f2fe4c7d2831e103d461e6",
+        "sha256": "2306c03da2ba81724afeb589c351ebbc0aa7d86005925be8f8735856dbe5e42d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.19"
+      "version": "1.2.2"
     },
     "vector_graphics_codec": {
       "dependency": "transitive",
@@ -2444,41 +3938,143 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics_compiler",
-        "sha256": "557a315b7d2a6dbb0aaaff84d857967ce6bdc96a63dc6ee2a57ce5a6ee5d3331",
+        "sha256": "142a9146f447d15b10bdc00e21d5f4d83e5b32bb5f8f8f5a04c75311344923a3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.17"
+      "version": "1.2.6"
     },
     "vector_math": {
       "dependency": "transitive",
       "description": {
         "name": "vector_math",
-        "sha256": "80b3257d1492ce4d091729e3a67a60407d227c27241d6927be0130c98e741803",
+        "sha256": "d530bd74fea330e6e364cda7a85019c434070188383e1cd8d9777ee586914c5b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.4"
+      "version": "2.2.0"
+    },
+    "video_editor": {
+      "dependency": "transitive",
+      "description": {
+        "path": ".",
+        "ref": "1eeb18e2b1ce36bd8ca70178c0d4b485e9982257",
+        "resolved-ref": "1eeb18e2b1ce36bd8ca70178c0d4b485e9982257",
+        "url": "https://github.com/ente/video_editor_fork.git"
+      },
+      "source": "git",
+      "version": "3.0.0"
+    },
+    "video_player": {
+      "dependency": "transitive",
+      "description": {
+        "name": "video_player",
+        "sha256": "0d55b1f1a31e5ad4c4967bfaa8ade0240b07d20ee4af1dfef5f531056512961a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.10.0"
+    },
+    "video_player_android": {
+      "dependency": "transitive",
+      "description": {
+        "name": "video_player_android",
+        "sha256": "877a6c7ba772456077d7bfd71314629b3fe2b73733ce503fc77c3314d43a0ca0",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.9.5"
+    },
+    "video_player_avfoundation": {
+      "dependency": "direct overridden",
+      "description": {
+        "path": "packages/video_player/video_player_avfoundation",
+        "ref": "e6f7518a2ea4b31cf44e7bd6f44b35b1d66b2085",
+        "resolved-ref": "e6f7518a2ea4b31cf44e7bd6f44b35b1d66b2085",
+        "url": "https://github.com/ente/packages.git"
+      },
+      "source": "git",
+      "version": "2.9.5"
+    },
+    "video_player_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "video_player_platform_interface",
+        "sha256": "16eaed5268c571c31840dc58ef8da5f0cd4db2a98490c3b8f1cf70122546c6e0",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "6.7.0"
+    },
+    "video_player_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "video_player_web",
+        "sha256": "9f3c00be2ef9b76a95d94ac5119fb843dca6f2c69e6c9968f6f2b6c9e7afbdeb",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.4.0"
+    },
+    "video_thumbnail": {
+      "dependency": "transitive",
+      "description": {
+        "name": "video_thumbnail",
+        "sha256": "181a0c205b353918954a881f53a3441476b9e301641688a581e0c13f00dc588b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.5.6"
+    },
+    "visibility_detector": {
+      "dependency": "transitive",
+      "description": {
+        "name": "visibility_detector",
+        "sha256": "dd5cc11e13494f432d15939c3aa8ae76844c42b723398643ce9addb88a5ed420",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.4.0+2"
     },
     "vm_service": {
       "dependency": "transitive",
       "description": {
         "name": "vm_service",
-        "sha256": "ddfa8d30d89985b96407efce8acbdd124701f96741f2d981ca860662f1c0dc02",
+        "sha256": "0016aef94fc66495ac78af5859181e3f3bf2026bd8eecc72b9565601e19ab360",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "15.2.0"
+    },
+    "wakelock_plus": {
+      "dependency": "transitive",
+      "description": {
+        "name": "wakelock_plus",
+        "sha256": "a474e314c3e8fb5adef1f9ae2d247e57467ad557fa7483a2b895bc1b421c5678",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.2"
+    },
+    "wakelock_plus_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "wakelock_plus_platform_interface",
+        "sha256": "b13f99e992e7ae6a152e16c5559d3c07ff445b13330192662494e614ca3e7d7b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "15.0.0"
+      "version": "1.5.1"
     },
     "watcher": {
       "dependency": "transitive",
       "description": {
         "name": "watcher",
-        "sha256": "0b7fd4a0bbc4b92641dbf20adfd7e3fd1398fe17102d94b674234563e110088a",
+        "sha256": "1398c9f081a753f9226febe8900fce8f7d0a67163334e1c94a2438339d79d635",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.2"
+      "version": "1.2.1"
     },
     "web": {
       "dependency": "transitive",
@@ -2510,15 +4106,65 @@
       "source": "hosted",
       "version": "3.0.3"
     },
+    "webdriver": {
+      "dependency": "transitive",
+      "description": {
+        "name": "webdriver",
+        "sha256": "2f3a14ca026957870cfd9c635b83507e0e51d8091568e90129fbf805aba7cade",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.1.0"
+    },
+    "webkit_inspection_protocol": {
+      "dependency": "transitive",
+      "description": {
+        "name": "webkit_inspection_protocol",
+        "sha256": "87d3f2333bb240704cd3f1c6b5b7acd8a10e7f0bc28c28dcf14e782014f4a572",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.1"
+    },
+    "wechat_assets_picker": {
+      "dependency": "transitive",
+      "description": {
+        "name": "wechat_assets_picker",
+        "sha256": "c307e50394c1e6dfcd5c4701e84efb549fce71444fedcf2e671c50d809b3e2a1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "9.8.0"
+    },
+    "wechat_picker_library": {
+      "dependency": "transitive",
+      "description": {
+        "name": "wechat_picker_library",
+        "sha256": "5cb61b9aa935b60da5b043f8446fbb9c5077419f20ccc4856bf444aec4f44bc1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.7"
+    },
+    "widgets_to_image": {
+      "dependency": "transitive",
+      "description": {
+        "name": "widgets_to_image",
+        "sha256": "9a251b95d3a9f10d72420dde9b7e3b0da5eddd47fb19cad066bc68c60b0d1dfb",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.0"
+    },
     "win32": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "win32",
-        "sha256": "329edf97fdd893e0f1e3b9e88d6a0e627128cc17cc316a8d67fda8f1451178ba",
+        "sha256": "d7cb55e04cd34096cd3a79b3330245f54cb96a370a1c27adb3c84b917de8b08e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.13.0"
+      "version": "5.15.0"
     },
     "win32_registry": {
       "dependency": "transitive",
@@ -2531,17 +4177,67 @@
       "version": "2.1.0"
     },
     "window_manager": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "window_manager",
-        "sha256": "51d50168ab267d344b975b15390426b1243600d436770d3f13de67e55b05ec16",
+        "sha256": "7eb6d6c4164ec08e1bf978d6e733f3cebe792e2a23fb07cbca25c2872bfdbdcd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.0"
+      "version": "0.5.1"
+    },
+    "wkt_parser": {
+      "dependency": "transitive",
+      "description": {
+        "name": "wkt_parser",
+        "sha256": "8a555fc60de3116c00aad67891bcab20f81a958e4219cc106e3c037aa3937f13",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.0"
+    },
+    "workmanager": {
+      "dependency": "transitive",
+      "description": {
+        "name": "workmanager",
+        "sha256": "065673b2a465865183093806925419d311a9a5e0995aa74ccf8920fd695e2d10",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.9.0+3"
+    },
+    "workmanager_android": {
+      "dependency": "transitive",
+      "description": {
+        "name": "workmanager_android",
+        "sha256": "9ae744db4ef891f5fcd2fb8671fccc712f4f96489a487a1411e0c8675e5e8cb7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.9.0+2"
+    },
+    "workmanager_apple": {
+      "dependency": "transitive",
+      "description": {
+        "name": "workmanager_apple",
+        "sha256": "1cc12ae3cbf5535e72f7ba4fde0c12dd11b757caf493a28e22d684052701f2ca",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.9.1+2"
+    },
+    "workmanager_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "workmanager_platform_interface",
+        "sha256": "f40422f10b970c67abb84230b44da22b075147637532ac501729256fcea10a47",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.9.1+1"
     },
     "xdg_directories": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "xdg_directories",
         "sha256": "7a3f37b05d989967cdddcbb571f1ea834867ae2faa29725fd085180e0883aa15",
@@ -2554,11 +4250,11 @@
       "dependency": "transitive",
       "description": {
         "name": "xml",
-        "sha256": "b015a8ad1c488f66851d762d3090a21c600e479dc75e68328c52774040cf9226",
+        "sha256": "971043b3a0d3da28727e40ed3e0b5d18b742fa5a68665cca88e74b7876d5e025",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.5.0"
+      "version": "6.6.1"
     },
     "xmlstream": {
       "dependency": "transitive",
@@ -2579,10 +4275,30 @@
       },
       "source": "hosted",
       "version": "3.1.3"
+    },
+    "yaml_edit": {
+      "dependency": "transitive",
+      "description": {
+        "name": "yaml_edit",
+        "sha256": "07c9e63ba42519745182b88ca12264a7ba2484d8239958778dfe4d44fe760488",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.2.4"
+    },
+    "zxing2": {
+      "dependency": "transitive",
+      "description": {
+        "name": "zxing2",
+        "sha256": "2677c49a3b9ca9457cb1d294fd4bd5041cac6aab8cdb07b216ba4e98945c684f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.4"
     }
   },
   "sdks": {
-    "dart": ">=3.7.2 <4.0.0",
-    "flutter": ">=3.29.0"
+    "dart": ">=3.10.3 <4.0.0",
+    "flutter": ">=3.38.4"
   }
 }
diff --git a/pkgs/by-name/en/ente-auth/strings.pubspec.lock.json b/pkgs/by-name/en/ente-auth/strings.pubspec.lock.json
deleted file mode 100644
index e90f6b6ec139..000000000000
--- a/pkgs/by-name/en/ente-auth/strings.pubspec.lock.json
+++ /dev/null
@@ -1,272 +0,0 @@
-{
-  "packages": {
-    "async": {
-      "dependency": "transitive",
-      "description": {
-        "name": "async",
-        "sha256": "758e6d74e971c3e5aceb4110bfd6698efc7f501675bcfe0c775459a8140750eb",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.13.0"
-    },
-    "boolean_selector": {
-      "dependency": "transitive",
-      "description": {
-        "name": "boolean_selector",
-        "sha256": "8aab1771e1243a5063b8b0ff68042d67334e3feab9e95b9490f9a6ebf73b42ea",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.1.2"
-    },
-    "characters": {
-      "dependency": "transitive",
-      "description": {
-        "name": "characters",
-        "sha256": "f71061c654a3380576a52b451dd5532377954cf9dbd272a78fc8479606670803",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.4.0"
-    },
-    "clock": {
-      "dependency": "transitive",
-      "description": {
-        "name": "clock",
-        "sha256": "fddb70d9b5277016c77a80201021d40a2247104d9f4aa7bab7157b7e3f05b84b",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.2"
-    },
-    "collection": {
-      "dependency": "transitive",
-      "description": {
-        "name": "collection",
-        "sha256": "2f5709ae4d3d59dd8f7cd309b4e023046b57d8a6c82130785d2b0e5868084e76",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.19.1"
-    },
-    "fake_async": {
-      "dependency": "transitive",
-      "description": {
-        "name": "fake_async",
-        "sha256": "5368f224a74523e8d2e7399ea1638b37aecfca824a3cc4dfdf77bf1fa905ac44",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.3.3"
-    },
-    "flutter": {
-      "dependency": "direct main",
-      "description": "flutter",
-      "source": "sdk",
-      "version": "0.0.0"
-    },
-    "flutter_lints": {
-      "dependency": "direct dev",
-      "description": {
-        "name": "flutter_lints",
-        "sha256": "5398f14efa795ffb7a33e9b6a08798b26a180edac4ad7db3f231e40f82ce11e1",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "5.0.0"
-    },
-    "flutter_localizations": {
-      "dependency": "direct main",
-      "description": "flutter",
-      "source": "sdk",
-      "version": "0.0.0"
-    },
-    "flutter_test": {
-      "dependency": "direct dev",
-      "description": "flutter",
-      "source": "sdk",
-      "version": "0.0.0"
-    },
-    "intl": {
-      "dependency": "direct main",
-      "description": {
-        "name": "intl",
-        "sha256": "3df61194eb431efc39c4ceba583b95633a403f46c9fd341e550ce0bfa50e9aa5",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.20.2"
-    },
-    "leak_tracker": {
-      "dependency": "transitive",
-      "description": {
-        "name": "leak_tracker",
-        "sha256": "6bb818ecbdffe216e81182c2f0714a2e62b593f4a4f13098713ff1685dfb6ab0",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "10.0.9"
-    },
-    "leak_tracker_flutter_testing": {
-      "dependency": "transitive",
-      "description": {
-        "name": "leak_tracker_flutter_testing",
-        "sha256": "f8b613e7e6a13ec79cfdc0e97638fddb3ab848452eff057653abd3edba760573",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.0.9"
-    },
-    "leak_tracker_testing": {
-      "dependency": "transitive",
-      "description": {
-        "name": "leak_tracker_testing",
-        "sha256": "6ba465d5d76e67ddf503e1161d1f4a6bc42306f9d66ca1e8f079a47290fb06d3",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.0.1"
-    },
-    "lints": {
-      "dependency": "transitive",
-      "description": {
-        "name": "lints",
-        "sha256": "c35bb79562d980e9a453fc715854e1ed39e24e7d0297a880ef54e17f9874a9d7",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "5.1.1"
-    },
-    "matcher": {
-      "dependency": "transitive",
-      "description": {
-        "name": "matcher",
-        "sha256": "dc58c723c3c24bf8d3e2d3ad3f2f9d7bd9cf43ec6feaa64181775e60190153f2",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.12.17"
-    },
-    "material_color_utilities": {
-      "dependency": "transitive",
-      "description": {
-        "name": "material_color_utilities",
-        "sha256": "f7142bb1154231d7ea5f96bc7bde4bda2a0945d2806bb11670e30b850d56bdec",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.11.1"
-    },
-    "meta": {
-      "dependency": "transitive",
-      "description": {
-        "name": "meta",
-        "sha256": "e3641ec5d63ebf0d9b41bd43201a66e3fc79a65db5f61fc181f04cd27aab950c",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.16.0"
-    },
-    "path": {
-      "dependency": "transitive",
-      "description": {
-        "name": "path",
-        "sha256": "75cca69d1490965be98c73ceaea117e8a04dd21217b37b292c9ddbec0d955bc5",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.9.1"
-    },
-    "sky_engine": {
-      "dependency": "transitive",
-      "description": "flutter",
-      "source": "sdk",
-      "version": "0.0.0"
-    },
-    "source_span": {
-      "dependency": "transitive",
-      "description": {
-        "name": "source_span",
-        "sha256": "254ee5351d6cb365c859e20ee823c3bb479bf4a293c22d17a9f1bf144ce86f7c",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.10.1"
-    },
-    "stack_trace": {
-      "dependency": "transitive",
-      "description": {
-        "name": "stack_trace",
-        "sha256": "8b27215b45d22309b5cddda1aa2b19bdfec9df0e765f2de506401c071d38d1b1",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.12.1"
-    },
-    "stream_channel": {
-      "dependency": "transitive",
-      "description": {
-        "name": "stream_channel",
-        "sha256": "969e04c80b8bcdf826f8f16579c7b14d780458bd97f56d107d3950fdbeef059d",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.1.4"
-    },
-    "string_scanner": {
-      "dependency": "transitive",
-      "description": {
-        "name": "string_scanner",
-        "sha256": "921cd31725b72fe181906c6a94d987c78e3b98c2e205b397ea399d4054872b43",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.4.1"
-    },
-    "term_glyph": {
-      "dependency": "transitive",
-      "description": {
-        "name": "term_glyph",
-        "sha256": "7f554798625ea768a7518313e58f83891c7f5024f88e46e7182a4558850a4b8e",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.2.2"
-    },
-    "test_api": {
-      "dependency": "transitive",
-      "description": {
-        "name": "test_api",
-        "sha256": "fb31f383e2ee25fbbfe06b40fe21e1e458d14080e3c67e7ba0acfde4df4e0bbd",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.7.4"
-    },
-    "vector_math": {
-      "dependency": "transitive",
-      "description": {
-        "name": "vector_math",
-        "sha256": "80b3257d1492ce4d091729e3a67a60407d227c27241d6927be0130c98e741803",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.1.4"
-    },
-    "vm_service": {
-      "dependency": "transitive",
-      "description": {
-        "name": "vm_service",
-        "sha256": "ddfa8d30d89985b96407efce8acbdd124701f96741f2d981ca860662f1c0dc02",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "15.0.0"
-    }
-  },
-  "sdks": {
-    "dart": ">=3.7.0-0 <4.0.0",
-    "flutter": ">=3.18.0-18.0.pre.54"
-  }
-}
diff --git a/pkgs/by-name/en/ente-auth/update.sh b/pkgs/by-name/en/ente-auth/update.sh
index 37b16a732435..04f9bdea334d 100755
--- a/pkgs/by-name/en/ente-auth/update.sh
+++ b/pkgs/by-name/en/ente-auth/update.sh
@@ -5,7 +5,7 @@ set -eou pipefail
 pkg_dir="$(dirname "$0")"
 
 gh-curl () {
-  curl --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "$1"
+  curl --location --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "$1"
 }
 
 version="$(gh-curl "https://api.github.com/repos/ente-io/ente/releases" | gojq 'map(select(.draft == false and .prerelease == false and (.tag_name | startswith("auth-v")))) | first | .tag_name' --raw-output)"
@@ -20,20 +20,14 @@ echo "Updating to $short_version"
 mobile_tree="$(gh-curl "https://api.github.com/repos/ente-io/ente/git/trees/$version" | gojq '.tree[] | select(.path == "mobile") | .url' --raw-output)"
 apps_tree="$(gh-curl "$mobile_tree" | gojq '.tree[] | select(.path == "apps") | .url' --raw-output)"
 auth_tree="$(gh-curl "$apps_tree" | gojq '.tree[] | select(.path == "auth") | .url' --raw-output)"
-packages_tree="$(gh-curl "$mobile_tree" | gojq '.tree[] | select(.path == "packages") | .url' --raw-output)"
-strings_tree="$(gh-curl "$packages_tree" | gojq '.tree[] | select(.path == "strings") | .url' --raw-output)"
 
 pushd "$pkg_dir"
 
 # Get lockfile and convert to JSON
 echo "Updating lockfile"
-pubspec_lock="$(gh-curl "$auth_tree" | gojq '.tree[] | select(.path == "pubspec.lock") | .url' --raw-output)"
+pubspec_lock="$(gh-curl "$mobile_tree" | gojq '.tree[] | select(.path == "pubspec.lock") | .url' --raw-output)"
 gh-curl "$pubspec_lock" | gojq '.content | @base64d' --raw-output | gojq --yaml-input > pubspec.lock.json
 
-echo "Updating strings lockfile"
-strings_pubspec_lock="$(gh-curl "$strings_tree" | gojq '.tree[] | select(.path == "pubspec.lock") | .url' --raw-output)"
-gh-curl "$strings_pubspec_lock" | gojq '.content | @base64d' --raw-output | gojq --yaml-input > strings.pubspec.lock.json
-
 echo "Updating git hashes"
 ./fetch-git-hashes.py
 
