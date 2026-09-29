From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serverpod_cli: 3.4.13 -> 4.0.3
Date: Tue, 29 Sep 2026 15:55:31 +0000
Message-ID: <568307.patch.10c3b3443933@nixpkgs.nixlore.dev>
In-Reply-To: <568307@nixpkgs.nixlore.dev>
References: <568307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568307/commits/10c3b3443933fd84f9832fd03308a3f4ad7789ba
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add missing sqlite3_connection_pool builder, and fix sqlite3
builder by stripping build.dart to allow dart compile to succeed.

Assisted-by: gemini-cli
---
 pkgs/by-name/se/serverpod_cli/package.nix     |  61 +--
 .../se/serverpod_cli/pubspec.lock.json        | 462 ++++++++++++++++--
 pkgs/by-name/se/serverpod_cli/update.sh       | 113 +++--
 .../dart/package-source-builders/default.nix  |   1 +
 .../sqlite3/default.nix                       |  10 +-
 .../sqlite3_connection_pool/default.nix       |  18 +
 6 files changed, 555 insertions(+), 110 deletions(-)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/sqlite3_connection_pool/default.nix

diff --git a/pkgs/by-name/se/serverpod_cli/package.nix b/pkgs/by-name/se/serverpod_cli/package.nix
index decf227d2b24..8d90ff747ae3 100644
--- a/pkgs/by-name/se/serverpod_cli/package.nix
+++ b/pkgs/by-name/se/serverpod_cli/package.nix
@@ -1,69 +1,52 @@
 {
   lib,
-  buildDartApplication,
   fetchFromGitHub,
-  yq-go,
+  buildDartApplication,
   versionCheckHook,
-  writableTmpDirAsHomeHook,
 }:
-buildDartApplication rec {
+
+buildDartApplication (finalAttrs: {
   pname = "serverpod_cli";
-  version = "3.4.13";
+  version = "4.0.3"; # will be updated
 
-  # Fetch the whole monorepo
   src = fetchFromGitHub {
     owner = "serverpod";
     repo = "serverpod";
-    tag = version;
-    hash = "sha256-IDIeYvjv4JqhzT39dQiVuNhwQ0STg/EwkwPRFqh5hCw=";
+    rev = finalAttrs.version;
+    hash = "sha256-ZdYHYaNpPicNxce7P4Z6VYM1dKgEniSowGbccg2Tqjc="; # will be updated
   };
 
-  sourceRoot = "${src.name}/tools/serverpod_cli";
-
-  dartEntryPoints = {
-    "bin/serverpod" = "bin/serverpod_cli.dart";
-  };
+  sourceRoot = "${finalAttrs.src.name}/tools/serverpod_cli";
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  nativeBuildInputs = [ yq-go ];
-
   nativeInstallCheckInputs = [
     versionCheckHook
-    writableTmpDirAsHomeHook
   ];
 
   doInstallCheck = true;
+  versionCheckProgramArg = [ "--version" ];
 
-  versionCheckKeepEnvironment = "HOME";
-
-  preBuild = ''
-    # Set productionMode to true.
+  postPatch = ''
     substituteInPlace lib/src/generated/version.dart \
       --replace-fail "const productionMode = false;" "const productionMode = true;"
-
-    # Remove the dependency_overrides section.
-    # Relative path overrides in the monorepo break the Nix build which expects
-    # all dependencies to be resolved via the lockfile.
-    yq -i 'del(.dependency_overrides)' pubspec.yaml
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    updateScript = {
+      command = [
+        ./update.sh
+        ./.
+      ];
+      supportedFeatures = [ "commit" ];
+    };
+  };
 
   meta = {
-    mainProgram = "serverpod";
     homepage = "https://serverpod.dev";
-    description = "Command line tools for Serverpod";
-    longDescription = ''
-      Serverpod is a next-generation app and web server,
-      built for the Flutter community.
-      It allows you to write your server-side code in Dart,
-      automatically generate your APIs, and hook up your
-      database with minimal effort. Serverpod is open-source,
-      and you can host your server anywhere.
-    '';
-    changelog = "https://raw.githubusercontent.com/serverpod/serverpod/${version}/CHANGELOG.md";
+    description = "Serverpod is a next-generation app and web server, written in Dart for the Flutter ecosystem";
+    mainProgram = "serverpod";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ KristijanZic ];
+    maintainers = [ lib.maintainers.eymeric ];
   };
-}
+})
diff --git a/pkgs/by-name/se/serverpod_cli/pubspec.lock.json b/pkgs/by-name/se/serverpod_cli/pubspec.lock.json
index 2a5fa7cab995..38b6d970e982 100644
--- a/pkgs/by-name/se/serverpod_cli/pubspec.lock.json
+++ b/pkgs/by-name/se/serverpod_cli/pubspec.lock.json
@@ -20,15 +20,25 @@
       "source": "hosted",
       "version": "10.2.0"
     },
+    "ansi_escape_codes": {
+      "dependency": "transitive",
+      "description": {
+        "name": "ansi_escape_codes",
+        "sha256": "68dfa36c8858bfdd5d6d9a64e09a88c9cf93d2c8e35c9df0cc0e75bccda9ee23",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.2.1"
+    },
     "archive": {
       "dependency": "direct main",
       "description": {
         "name": "archive",
-        "sha256": "ace891da0862b0e4cabbb064ee3fd87b2728b898949fdb366d83fe98342c9f19",
+        "sha256": "6c5bcd986e06b94e3c40244af471750840a3d2341d1f9763a1100a14add517b4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.2.0"
+      "version": "4.3.0"
     },
     "args": {
       "dependency": "direct main",
@@ -60,25 +70,55 @@
       "source": "hosted",
       "version": "2.1.2"
     },
+    "buffer": {
+      "dependency": "transitive",
+      "description": {
+        "name": "buffer",
+        "sha256": "389da2ec2c16283c8787e0adaede82b1842102f8c8aae2f49003a766c5c6b3d1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.3"
+    },
     "built_collection": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "built_collection",
-        "sha256": "376e3dd27b51ea877c28d525560790aee2e6fbb5f20e2f85d5081027d94e2100",
+        "sha256": "44922ecebd8e3d0cef743dadd3b54df4e87e2a4c52a29465a1872aa9e192caa8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.1"
+      "version": "5.1.2"
     },
     "built_value": {
       "dependency": "transitive",
       "description": {
         "name": "built_value",
-        "sha256": "31b24be6615ec7fcf70b3aa5a7469fe35826485e639a16dd7eb83ba30e4cc6a8",
+        "sha256": "f87ea98192116f7093cb214551ce1929caae0681fdba282b3d8b4462adee7bb7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "8.13.0"
+    },
+    "characters": {
+      "dependency": "transitive",
+      "description": {
+        "name": "characters",
+        "sha256": "faf38497bda5ead2a8c7615f4f7939df04333478bf32e4173fcb06d428b5716b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.12.7"
+      "version": "1.4.1"
+    },
+    "charcode": {
+      "dependency": "transitive",
+      "description": {
+        "name": "charcode",
+        "sha256": "fb0f1107cac15a5ea6ef0a6ef71a807b9e4267c713bb93e00e92d737cc8dbd8a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.0"
     },
     "checked_yaml": {
       "dependency": "transitive",
@@ -114,11 +154,21 @@
       "dependency": "direct main",
       "description": {
         "name": "cli_tools",
-        "sha256": "af507d13e9522e207aeacddb1fcb84814f36eed46dd536010d1ee78ef0f99449",
+        "sha256": "d731fb35907a473da4574ace91393f5d8f960b0e276b671a67883e23b3a7400a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.11.0"
+      "version": "0.13.2"
+    },
+    "cli_util": {
+      "dependency": "transitive",
+      "description": {
+        "name": "cli_util",
+        "sha256": "89b8801ba49f8b593fbf2d3e59efd0f566c46cd4ba6837ae2610c72b52a0f899",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.6.0"
     },
     "clock": {
       "dependency": "transitive",
@@ -130,15 +180,25 @@
       "source": "hosted",
       "version": "1.1.3"
     },
+    "code_assets": {
+      "dependency": "direct main",
+      "description": {
+        "name": "code_assets",
+        "sha256": "828110d598123b5ea96c00c9f3c72105bf79f8ee36c20a39b26209ade421ec57",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.0"
+    },
     "code_builder": {
       "dependency": "direct main",
       "description": {
         "name": "code_builder",
-        "sha256": "aa5932e94c6c39c2f9ec4e5e06dfdd11a9430a61f6c41b6ba75b28ce0c481baf",
+        "sha256": "6a6cab2ba4680d6423f34a9b972a4c9a94ebe1b62ecec4e1a1f2cba91fd1319d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.12.0"
+      "version": "4.11.1"
     },
     "collection": {
       "dependency": "direct main",
@@ -154,11 +214,11 @@
       "dependency": "direct main",
       "description": {
         "name": "config",
-        "sha256": "7ab448e904baf3991878881be208b4298b2c1737852529238340dc780c575bda",
+        "sha256": "28dbe3a3b2881f929787d50681d7a3c37b0e7ed928232bf6e24f12995ec6c102",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.8.4"
+      "version": "0.9.1"
     },
     "convert": {
       "dependency": "transitive",
@@ -190,15 +250,35 @@
       "source": "hosted",
       "version": "3.0.7"
     },
+    "dart_data_home": {
+      "dependency": "direct main",
+      "description": {
+        "name": "dart_data_home",
+        "sha256": "61b80017c4131cd3d52e8e89ecba4208c2f625cb80307c8d468d23680bc572be",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.1"
+    },
     "dart_mappable": {
       "dependency": "transitive",
       "description": {
         "name": "dart_mappable",
-        "sha256": "960746478faaa68ed6b9d3c6fd03c87c7b8614e6c33e75fe1b0c6d7a60adcf29",
+        "sha256": "9515fee2997a47c22a7e55d7c38c63ff395688c0f8152a7b9bd2831b082a6d55",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.8.0"
+      "version": "4.10.0"
+    },
+    "dart_mcp": {
+      "dependency": "direct main",
+      "description": {
+        "name": "dart_mcp",
+        "sha256": "852b51da915d679be8d051e2e3b6c68ed19fe685f1c676bb35272a2d73ceac7a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.5.2"
     },
     "dart_style": {
       "dependency": "direct main",
@@ -210,8 +290,28 @@
       "source": "hosted",
       "version": "3.1.7"
     },
-    "ffi": {
+    "data_assets": {
+      "dependency": "direct main",
+      "description": {
+        "name": "data_assets",
+        "sha256": "8bfdbf25ec8a0f4b5a3c993042c4ab9996ba354f0b03d40f4e360f3730d71cae",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.20.0"
+    },
+    "equatable": {
       "dependency": "transitive",
+      "description": {
+        "name": "equatable",
+        "sha256": "3bce007a596ff8b3119c45d68aaef631272537c03d30e5d4534dd24bf4c5eaa2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.0"
+    },
+    "ffi": {
+      "dependency": "direct main",
       "description": {
         "name": "ffi",
         "sha256": "6d7fd89431262d8f3125e81b50d3847a091d846eafcd4fdb88dd06f36d705a45",
@@ -220,8 +320,18 @@
       "source": "hosted",
       "version": "2.2.0"
     },
-    "file": {
+    "ffi_leak_tracker": {
       "dependency": "transitive",
+      "description": {
+        "name": "ffi_leak_tracker",
+        "sha256": "4093d4ef9ca06ffe2786e73bfb25e22aa92112b9bb4ec941f11e3e6b61489a97",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.2"
+    },
+    "file": {
+      "dependency": "direct main",
       "description": {
         "name": "file",
         "sha256": "a3b4f84adafef897088c160faf7dfffb7696046cb13ae90b508c2cbc95d3b8d4",
@@ -270,6 +380,46 @@
       "source": "hosted",
       "version": "2.2.0"
     },
+    "graphs": {
+      "dependency": "transitive",
+      "description": {
+        "name": "graphs",
+        "sha256": "741bbf84165310a68ff28fe9e727332eef1407342fca52759cb21ad8177bb8d0",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.3.2"
+    },
+    "hooks": {
+      "dependency": "direct main",
+      "description": {
+        "name": "hooks",
+        "sha256": "eaac480a35ec0814146c2c48d96aaa829e0e44a7662c88ae84c9edf4bc35651f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.2.0"
+    },
+    "hooks_runner": {
+      "dependency": "direct main",
+      "description": {
+        "name": "hooks_runner",
+        "sha256": "f9b924b204fd325d6945d5f92821ab3ac626e425c4aff1c6ffda48ba5e22c896",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.6.4"
+    },
+    "hotreloader": {
+      "dependency": "transitive",
+      "description": {
+        "name": "hotreloader",
+        "sha256": "66871df468fc24eee81f1a0a7cb98acc104716f9b7376d355437b48d633c4ebf",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.4.0"
+    },
     "http": {
       "dependency": "direct main",
       "description": {
@@ -300,6 +450,16 @@
       "source": "hosted",
       "version": "4.1.2"
     },
+    "image": {
+      "dependency": "transitive",
+      "description": {
+        "name": "image",
+        "sha256": "a1e7f4951e538a568e14b856702afc9ae1d2f4b202daced8d22c1b9cd211ce89",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.10.1"
+    },
     "intl": {
       "dependency": "direct main",
       "description": {
@@ -320,6 +480,16 @@
       "source": "hosted",
       "version": "1.1.0"
     },
+    "isolated_object": {
+      "dependency": "direct main",
+      "description": {
+        "name": "isolated_object",
+        "sha256": "b52bf712237ee196a3724e8467fe1ef9286842070c22fcd57e01455e1539ab8f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.0"
+    },
     "json_annotation": {
       "dependency": "transitive",
       "description": {
@@ -351,7 +521,7 @@
       "version": "6.1.0"
     },
     "logging": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "logging",
         "sha256": "c8245ada5f1717ed44271ed1c26b8ce85ca3228fd2ffdb75468ab01979309d61",
@@ -370,6 +540,16 @@
       "source": "hosted",
       "version": "0.4.0"
     },
+    "markdown": {
+      "dependency": "transitive",
+      "description": {
+        "name": "markdown",
+        "sha256": "ee85086ad7698b42522c6ad42fe195f1b9898e4d974a1af4576c1a3a176cada9",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "7.3.1"
+    },
     "matcher": {
       "dependency": "transitive",
       "description": {
@@ -400,6 +580,26 @@
       "source": "hosted",
       "version": "2.1.0"
     },
+    "native_toolchain_c": {
+      "dependency": "transitive",
+      "description": {
+        "name": "native_toolchain_c",
+        "sha256": "90eaad8059ebc2004a63810a4696ea9acdb02473e47ed3b6b3bafb100ac77e31",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.19.5"
+    },
+    "nocterm": {
+      "dependency": "direct main",
+      "description": {
+        "name": "nocterm",
+        "sha256": "b2e3160cadb4bab94d246e20e393820f09a2e1e8e6ed7a2d6a46f7358d65d083",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.9.0"
+    },
     "node_preamble": {
       "dependency": "transitive",
       "description": {
@@ -440,6 +640,16 @@
       "source": "hosted",
       "version": "1.9.1"
     },
+    "platform": {
+      "dependency": "transitive",
+      "description": {
+        "name": "platform",
+        "sha256": "a36d119c13416516a7b5913fbe8af8531e11633d784c550b2125f76c758524ec",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.2.0"
+    },
     "pool": {
       "dependency": "transitive",
       "description": {
@@ -460,6 +670,26 @@
       "source": "hosted",
       "version": "6.5.2"
     },
+    "postgres": {
+      "dependency": "direct dev",
+      "description": {
+        "name": "postgres",
+        "sha256": "ff617b500da893a7bd66977b2185dc0ee52057aa9ddf1e225a37d67350a899e5",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.5.17"
+    },
+    "process": {
+      "dependency": "transitive",
+      "description": {
+        "name": "process",
+        "sha256": "4242ba3508d37e01808bdf71ad1d5bb93a8d671bf2e7450e6b1b353fb0808891",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.0.6"
+    },
     "pub_api_client": {
       "dependency": "direct main",
       "description": {
@@ -490,6 +720,16 @@
       "source": "hosted",
       "version": "1.6.0"
     },
+    "quiver": {
+      "dependency": "direct main",
+      "description": {
+        "name": "quiver",
+        "sha256": "ea0b925899e64ecdfbf9c7becb60d5b50e706ade44a85b2363be2a22d88117d2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.2.2"
+    },
     "recase": {
       "dependency": "direct main",
       "description": {
@@ -500,6 +740,16 @@
       "source": "hosted",
       "version": "4.1.0"
     },
+    "record_use": {
+      "dependency": "transitive",
+      "description": {
+        "name": "record_use",
+        "sha256": "1cb8564af8d43b464294411db9217f5ec04891c6f22ee2c32d73ae05e88a6bd2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.1"
+    },
     "rfc_6901": {
       "dependency": "transitive",
       "description": {
@@ -514,51 +764,101 @@
       "dependency": "transitive",
       "description": {
         "name": "serverpod_client",
-        "sha256": "8388185c0eefe2c356c271427d37427cf2b366b3c095da79b7d8be9940cb10bd",
+        "sha256": "7e8df97e386635ddc8a838af890100a98814170aa118d6245918ad0e2cf160bb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.13"
+      "version": "4.0.3"
+    },
+    "serverpod_database": {
+      "dependency": "direct main",
+      "description": {
+        "name": "serverpod_database",
+        "sha256": "761463ecb24201fa5743f9938e4bc20b0c29a35c0a03d1ee36085f6f57a76eb5",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.0.3"
+    },
+    "serverpod_embedded_postgres": {
+      "dependency": "direct main",
+      "description": {
+        "name": "serverpod_embedded_postgres",
+        "sha256": "f98b685137b74b767097131cc93da4881ff9c2184e5eb85c63b923122a26fdd1",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.0.3"
     },
     "serverpod_lints": {
       "dependency": "direct dev",
       "description": {
         "name": "serverpod_lints",
-        "sha256": "61dd19505fb02a4df0fe9cfb9b6c14890b2cc54d10034bf2cafd19eabc8362ac",
+        "sha256": "c1d6a338e98249c9f6954466cb5762d81013917234c60f030a4ff8d4b99dd9a3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.13"
+      "version": "4.0.3"
+    },
+    "serverpod_logging": {
+      "dependency": "transitive",
+      "description": {
+        "name": "serverpod_logging",
+        "sha256": "177d3f53144f2811c2df01bb5134fae59db48129fac62efef11d12407feae6a7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.0"
+    },
+    "serverpod_logging_cli": {
+      "dependency": "direct main",
+      "description": {
+        "name": "serverpod_logging_cli",
+        "sha256": "dc887fa31b3c9b7ab055bc287cb2b8f711c155c880e79fdaf23960f281fc46db",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.0"
     },
     "serverpod_serialization": {
       "dependency": "direct main",
       "description": {
         "name": "serverpod_serialization",
-        "sha256": "807afab39b758f7b21a870af87abfaa24ebdf49aa5d1d9d122b0f3e51157873e",
+        "sha256": "35f02a34ef6843d5d5077fe3829ece5c7226dc53a4ebe9c1a2da563a3ccce1d1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.13"
+      "version": "4.0.3"
     },
     "serverpod_service_client": {
       "dependency": "direct main",
       "description": {
         "name": "serverpod_service_client",
-        "sha256": "18e8a001a4b901392d02ba337fe63f64a532ca347a5b6f85243cfe4bd229d00d",
+        "sha256": "5c21cfca2fb8b85faa7166bcc8ab5137b8644801cf4b0cc0b3978659693c8cc0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.13"
+      "version": "4.0.3"
     },
     "serverpod_shared": {
       "dependency": "direct main",
       "description": {
         "name": "serverpod_shared",
-        "sha256": "31691846277a6610a63bdec41dca61cd794ddc746becf875a1cc7bdd572fd651",
+        "sha256": "99e1e2ee568d9e00cedf8ff0b9d22a330a0c4f999e9fe156ec3d8519a30417fe",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.13"
+      "version": "4.0.3"
+    },
+    "serverpod_tui": {
+      "dependency": "direct main",
+      "description": {
+        "name": "serverpod_tui",
+        "sha256": "8dc665ecdd4ebb99672cf2e0929af1fb990fa2253d1fc11dd4a4897e145bfb67",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.12.0"
     },
     "shelf": {
       "dependency": "transitive",
@@ -600,6 +900,16 @@
       "source": "hosted",
       "version": "3.0.0"
     },
+    "skills": {
+      "dependency": "direct main",
+      "description": {
+        "name": "skills",
+        "sha256": "fa40ea81923e608e0affd8f7a94f9e2f58f9ec7122f06d7240919d8181cdfcf3",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.3.1"
+    },
     "source_map_stack_trace": {
       "dependency": "transitive",
       "description": {
@@ -630,6 +940,56 @@
       "source": "hosted",
       "version": "1.10.2"
     },
+    "sqlite3": {
+      "dependency": "transitive",
+      "description": {
+        "name": "sqlite3",
+        "sha256": "fa3fd961e83b2dca8890a7b1014ab1226831d2b5908067c0ab7f385ffb655caf",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.6.0"
+    },
+    "sqlite3_connection_pool": {
+      "dependency": "transitive",
+      "description": {
+        "name": "sqlite3_connection_pool",
+        "sha256": "b01024fd67922680e5512abf3201974dab2d98d0664d145ec741740b448fdc5f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.11"
+    },
+    "sqlite3_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "sqlite3_web",
+        "sha256": "8c140bd9124c060dd54227c5ccc5e1ce32123ef5d0c2f8cf46820c6c511c6c63",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.9.5"
+    },
+    "sqlite_async": {
+      "dependency": "transitive",
+      "description": {
+        "name": "sqlite_async",
+        "sha256": "40c7d6f660322e4a2b4367ff75b9d5111389441aaa87e44f417420b56e0b0c97",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.14.5"
+    },
+    "sqlparser": {
+      "dependency": "transitive",
+      "description": {
+        "name": "sqlparser",
+        "sha256": "40bdddb306a727be9ce510bd2d2b9a6c9db6c586d846ef7b22e3990a2b24f02d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.44.5"
+    },
     "stack_trace": {
       "dependency": "transitive",
       "description": {
@@ -650,6 +1010,16 @@
       "source": "hosted",
       "version": "2.1.4"
     },
+    "stream_transform": {
+      "dependency": "direct main",
+      "description": {
+        "name": "stream_transform",
+        "sha256": "a00e5f18bffc764f923e7dec1038527f7fe7a1791361a7117f0358193f13d53a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.2"
+    },
     "string_scanner": {
       "dependency": "transitive",
       "description": {
@@ -661,7 +1031,7 @@
       "version": "1.4.1"
     },
     "super_string": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "super_string",
         "sha256": "ba41acf9fbb318b3fc0d57c9235779100394d85d83f45ab533615df1f3146ea7",
@@ -751,7 +1121,7 @@
       "version": "4.6.0"
     },
     "vm_service": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "vm_service",
         "sha256": "5f37239c4851efcef929cea7824e76df7f2f0970aef85d66bbc430afa40e72f0",
@@ -810,6 +1180,26 @@
       "source": "hosted",
       "version": "1.2.1"
     },
+    "whiskers": {
+      "dependency": "direct main",
+      "description": {
+        "name": "whiskers",
+        "sha256": "099799a838ebce1f28809547bb7f2e8fd9b44f4c2bebea9921ab548d95350b64",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.1"
+    },
+    "win32": {
+      "dependency": "direct main",
+      "description": {
+        "name": "win32",
+        "sha256": "a0b93865d5644f11cf6a8c3f6db909f1ec168958b5805f6cc684adea957cd63d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "6.4.0"
+    },
     "yaml": {
       "dependency": "direct main",
       "description": {
@@ -829,9 +1219,19 @@
       },
       "source": "hosted",
       "version": "2.2.4"
+    },
+    "zmodem": {
+      "dependency": "transitive",
+      "description": {
+        "name": "zmodem",
+        "sha256": "3b7e5b29f3a7d8aee472029b05165a68438eff2f3f7766edf13daba1e297adbf",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.6"
     }
   },
   "sdks": {
-    "dart": ">=3.10.0 <4.0.0"
+    "dart": ">=3.12.2 <4.0.0"
   }
 }
diff --git a/pkgs/by-name/se/serverpod_cli/update.sh b/pkgs/by-name/se/serverpod_cli/update.sh
index 44d18ed69ede..604f014a596e 100755
--- a/pkgs/by-name/se/serverpod_cli/update.sh
+++ b/pkgs/by-name/se/serverpod_cli/update.sh
@@ -1,56 +1,93 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils jq yq-go git nix-prefetch-github common-updater-scripts dart
+#!nix-shell -i bash -p curl jq dart yq-go nix
 
-set -euo pipefail
+set -e
 
-PACKAGE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
-NIX_FILE="$PACKAGE_DIR/package.nix"
+# Get the directory where this script is located
+script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
 
-echo "Checking for latest serverpod version..."
-latest_version=$(git ls-remote --tags https://github.com/serverpod/serverpod.git | \
-    grep -v "\^{}" | \
-    cut -f2 | \
-    sed 's/refs\/tags\///' | \
-    grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' | \
-    sort -V | \
-    tail -n 1)
+# Fetch the latest tags from GitHub
+echo "Fetching latest tags from GitHub..." >&2
+tags=$(curl -s ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "https://api.github.com/repos/serverpod/serverpod/tags?per_page=100")
 
-current_version=$(sed -n 's/^[[:space:]]*version = "\(.*\)";/\1/p' "$NIX_FILE")
+if [ -z "$tags" ]; then
+  echo "Error: Failed to fetch tags from GitHub" >&2
+  exit 1
+fi
+
+# Extract the latest stable version tag (skip dev versions, etc)
+# Tags are like "4.0.3"
+latest_release=$(echo "$tags" | jq -r '.[].name | select(test("^[0-9]+\\.[0-9]+\\.[0-9]+$"))' | head -1)
 
-if [[ "$latest_version" == "$current_version" ]]; then
-    echo "serverpod_cli is already up to date ($current_version)"
-    exit 0
+if [ -z "$latest_release" ]; then
+  echo "Error: Could not find any stable release tags" >&2
+  exit 1
 fi
 
-echo "Updating serverpod_cli from $current_version to $latest_version"
+new_version=${latest_release}
+
+# Get current version from package.nix
+current_version=$(grep 'version = ' "$script_dir/package.nix" | head -1 | sed 's/.*version = "\(.*\)".*/\1/')
 
-echo "Prefetching source for $latest_version..."
-PREFETCH_OUT=$(nix-prefetch-github serverpod serverpod --rev "$latest_version")
-echo "Prefetch output: $PREFETCH_OUT"
-new_hash=$(echo "$PREFETCH_OUT" | jq -r .hash)
-echo "New hash: $new_hash"
+echo "Current version: $current_version" >&2
+echo "Latest version: $new_version" >&2
+
+if [ "$new_version" = "$current_version" ]; then
+  echo "Already at latest version" >&2
+  exit 0
+fi
 
-update-source-version serverpod_cli "$latest_version" "$new_hash" --version-key=version --file="$NIX_FILE"
+# Create a temporary directory
+tmpdir=$(mktemp -d)
+trap "rm -rf $tmpdir" EXIT
 
-echo "Generating fresh pubspec.lock.json..."
-TMPDIR=$(mktemp -d)
-trap 'rm -rf "$TMPDIR"' EXIT
+echo "Downloading serverpod ${latest_release} from GitHub..." >&2
+archive_url="https://github.com/serverpod/serverpod/archive/refs/tags/${latest_release}.tar.gz"
+archive_path="$tmpdir/serverpod.tar.gz"
 
-src=$(nix-build --no-link . -A serverpod_cli.src)
+if ! curl -sL -o "$archive_path" "$archive_url"; then
+  echo "Error: Failed to download archive" >&2
+  exit 1
+fi
 
-cp -r "$src/tools/serverpod_cli/"* "$TMPDIR/"
-chmod -R +w "$TMPDIR"
-cd "$TMPDIR"
+echo "Extracting archive..." >&2
+tar -xzf "$archive_path" -C "$tmpdir"
 
-# Remove dependency_overrides as in the nix build
-yq -i 'del(.dependency_overrides)' pubspec.yaml
+extracted_dir=$(tar -tzf "$archive_path" | head -1 | cut -d/ -f1)
+source_dir="$tmpdir/$extracted_dir"
 
-# Generate lockfile because it's not included in the source
-if ! test -f pubspec.lock; then
-  dart pub get
+# Compute the hash from the downloaded and unpacked archive
+echo "Computing source hash..." >&2
+new_hash=$(nix-hash --type sha256 --sri "$source_dir")
+if [ -z "$new_hash" ]; then
+  echo "Error: Failed to compute source hash" >&2
+  exit 1
 fi
 
-# Convert to JSON
-yq -o=json . pubspec.lock > "$PACKAGE_DIR/pubspec.lock.json"
+echo "Generating pubspec.lock..." >&2
+cd "$source_dir/tools/serverpod_cli"
+sed -i '/resolution: workspace/d' pubspec.yaml
+dart pub get
+
+echo "Converting to JSON..." >&2
+yq eval --output-format=json --prettyPrint pubspec.lock > "$tmpdir/pubspec.lock.json"
+
+cp "$tmpdir/pubspec.lock.json" "$script_dir/pubspec.lock.json"
+echo "Updated pubspec.lock.json" >&2
+
+# Update version in package.nix
+sed -i "s/version = \"[^\"]*\";/version = \"${new_version}\";/" "$script_dir/package.nix"
+echo "Updated version to ${new_version}" >&2
+
+# Update hash in package.nix
+sed -i "s|hash = \"[^\"]*\";|hash = \"${new_hash}\";|" "$script_dir/package.nix"
+echo "Updated hash" >&2
 
-echo "Update complete: $current_version -> $latest_version"
+# Output commit message
+printf '{
+  "attrPath": "serverpod_cli",
+  "oldVersion": "%s",
+  "newVersion": "%s",
+  "files": ["pubspec.lock.json", "package.nix"],
+  "commitMessage": "serverpod_cli: %s -> %s"
+}' "$current_version" "$new_version" "$current_version" "$new_version"
diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index a24eae957027..6d6ce675dd57 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -20,6 +20,7 @@
   sentry_flutter = callPackage ./sentry_flutter { };
   sqlcipher_flutter_libs = callPackage ./sqlcipher_flutter_libs { };
   sqlite3 = callPackage ./sqlite3 { };
+  sqlite3_connection_pool = callPackage ./sqlite3_connection_pool { };
   sqlite3_flutter_libs = callPackage ./sqlite3_flutter_libs { };
   system_tray = callPackage ./system-tray { };
   super_native_extensions = callPackage ./super_native_extensions { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
index dc4860e72d6d..d7801601033e 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
@@ -26,6 +26,8 @@ let
           {
             _3_5_0-aarch64-linux = "sha256-m2Op1KowdxErQ9nFa1+0TIshwjBSdXdrnlsyO4mULos=";
             _3_5_0-x86_64-linux = "sha256-GH+3MhYXTwWD7WmEHzc8wecYcaOcCXsy93UWiEjh6Eo=";
+            _3_6_0-aarch64-linux = "sha256-MHt26xqayuRRfM6iJTAiC6Pe7ez7FuWiY1ZLaqEwwp8=";
+            _3_6_0-x86_64-linux = "sha256-zQkSbJ6FGR8rT1fmwLzSMsdIH1b7HWWbeTdMytIb/vk=";
           }
           .${"_" + (lib.replaceStrings [ "." ] [ "_" ] version) + "-" + stdenv.hostPlatform.system}
             or (throw ''
@@ -52,7 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
     preFixupHooks+=(sqliteFixupHook)
   '';
 
-  postPatch =
+  postPatch = ''
+    rm -f hook/build.dart
+  ''
+  + (
     if lib.versionAtLeast version "3.5.0" then
       ''
         substituteInPlace lib/src/hook/compile/description.dart \
@@ -65,7 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
       lib.optionalString (lib.versionAtLeast version "3.2.0") ''
         substituteInPlace lib/src/hook/description.dart \
           --replace-fail "return PrecompiledFromGithubAssets(LibraryType.sqlite3);" "return LookupSystem('sqlite3');"
-      '';
+      ''
+  );
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3_connection_pool/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3_connection_pool/default.nix
new file mode 100644
index 000000000000..e266308bc859
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3_connection_pool/default.nix
@@ -0,0 +1,18 @@
+{ stdenv }:
+{ version, src, ... }:
+
+stdenv.mkDerivation {
+  pname = "sqlite3_connection_pool";
+  inherit version src;
+  inherit (src) passthru;
+
+  postPatch = ''
+    rm -f hook/build.dart
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    cp --recursive . "$out"
+    runHook postInstall
+  '';
+}
