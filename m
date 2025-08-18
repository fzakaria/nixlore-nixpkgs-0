From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bloomeetunes: 2.11.6 -> 2.12.3
Date: Mon, 18 Aug 2025 22:09:33 +0000
Message-ID: <434853.patch.3342bb3b479b@nixpkgs.nixlore.dev>
In-Reply-To: <434853@nixpkgs.nixlore.dev>
References: <434853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434853/commits/3342bb3b479b7a690946c3ae1039f94d5ec70a5a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloomeetunes/gitHashes.json   |   3 +
 pkgs/by-name/bl/bloomeetunes/package.nix      |  33 ++--
 .../by-name/bl/bloomeetunes/pubspec.lock.json | 152 ++++++++----------
 .../bl/bloomeetunes/update-gitHashes.py       |  51 ++++++
 pkgs/by-name/bl/bloomeetunes/update.sh        |  15 +-
 5 files changed, 145 insertions(+), 109 deletions(-)
 create mode 100644 pkgs/by-name/bl/bloomeetunes/gitHashes.json
 create mode 100755 pkgs/by-name/bl/bloomeetunes/update-gitHashes.py

diff --git a/pkgs/by-name/bl/bloomeetunes/gitHashes.json b/pkgs/by-name/bl/bloomeetunes/gitHashes.json
new file mode 100644
index 000000000000..b31c86d38327
--- /dev/null
+++ b/pkgs/by-name/bl/bloomeetunes/gitHashes.json
@@ -0,0 +1,3 @@
+{
+  "youtube_explode_dart": "sha256-sm03iUx3P8suXdcymXz4EZbQPeKA2HlpivGzsp73Qhs="
+}
diff --git a/pkgs/by-name/bl/bloomeetunes/package.nix b/pkgs/by-name/bl/bloomeetunes/package.nix
index c155618d562d..3e0105dec143 100644
--- a/pkgs/by-name/bl/bloomeetunes/package.nix
+++ b/pkgs/by-name/bl/bloomeetunes/package.nix
@@ -1,29 +1,30 @@
 {
-  autoPatchelfHook,
   lib,
+  flutter327,
   fetchFromGitHub,
-  flutter324,
-  mpv,
-  makeDesktopItem,
+  autoPatchelfHook,
   copyDesktopItems,
+  makeDesktopItem,
+  mpv-unwrapped,
 }:
 
-flutter324.buildFlutterApplication rec {
+let
+  version = "2.12.3";
+in
+flutter327.buildFlutterApplication {
   pname = "bloomeetunes";
-  version = "2.11.6";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "HemantKArya";
     repo = "BloomeeTunes";
-    tag = "v${version}+171";
-    hash = "sha256-gSAe5S5rdcNLP4v7NTchQj3UJ/h6msLax9H77w+JJnk=";
+    tag = "v${version}+177";
+    hash = "sha256-PZXBdS9lmQGP2hTqCF+vsMwIPp/vHncqAmJWngWhRB4=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  gitHashes = {
-    youtube_explode_dart = "sha256-ctUSoXLUJCu23hvEzYy5EoTCv7gG79rEiMFX7i1RGX0=";
-  };
+  gitHashes = lib.importJSON ./gitHashes.json;
 
   nativeBuildInputs = [
     autoPatchelfHook
@@ -40,16 +41,16 @@ flutter324.buildFlutterApplication rec {
     })
   ];
 
+  preBuild = ''
+    echo "CLIENT_ID = XXXXX\nCLIENT_SECRET = XXXX EOF" > assets/.env
+  '';
+
   postInstall = ''
     install -Dm644 assets/icons/bloomee_new_logo_c.png $out/share/pixmaps/bloomeetunes.png
   '';
 
   extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : $out/app/bloomeetunes/lib:${
-      lib.makeLibraryPath [
-        mpv
-      ]
-    }
+    --prefix LD_LIBRARY_PATH : $out/app/bloomeetunes/lib:${lib.makeLibraryPath [ mpv-unwrapped ]}
   '';
 
   passthru.updateScript = ./update.sh;
diff --git a/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json b/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json
index 7ac5e40f623a..1a9fffec88de 100644
--- a/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json
+++ b/pkgs/by-name/bl/bloomeetunes/pubspec.lock.json
@@ -90,6 +90,16 @@
       "source": "hosted",
       "version": "0.1.3"
     },
+    "audio_service_win": {
+      "dependency": "direct main",
+      "description": {
+        "name": "audio_service_win",
+        "sha256": "8e8cd6a576901e4386dc22a8ca6d959317bf41c74b2bc4c6c5466826d0e529e8",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.2"
+    },
     "audio_session": {
       "dependency": "direct main",
       "description": {
@@ -194,11 +204,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "build_runner",
-        "sha256": "dd09dd4e2b078992f42aac7f1a622f01882a8492fef08486b27ddde929c19f04",
+        "sha256": "028819cfb90051c6b5440c7e574d1896f8037e3c96cf17aaeb054c9311cfbf4d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.12"
+      "version": "2.4.13"
     },
     "build_runner_core": {
       "dependency": "transitive",
@@ -264,11 +274,11 @@
       "dependency": "direct main",
       "description": {
         "name": "carousel_slider",
-        "sha256": "7b006ec356205054af5beaef62e2221160ea36b90fb70a35e4deacd49d0349ae",
+        "sha256": "bcc61735345c9ab5cb81073896579e735f81e35fd588907a393143ea986be8ff",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.0.0"
+      "version": "5.1.1"
     },
     "characters": {
       "dependency": "transitive",
@@ -324,11 +334,11 @@
       "dependency": "transitive",
       "description": {
         "name": "collection",
-        "sha256": "ee67cb0715911d28db6bf4af1026078bd6f0128b07a5f66fb2ed94ec6783c09a",
+        "sha256": "a1ace0a119f20aabc852d165077c036cd864315bd99b7eaa10a60100341941bf",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.18.0"
+      "version": "1.19.0"
     },
     "connectivity_plus": {
       "dependency": "direct main",
@@ -534,11 +544,11 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "825aec673606875c33cd8d3c4083f1a3c3999015a84178b317b7ef396b7384f3",
+        "sha256": "cacfdc5abe93e64d418caa9256eef663499ad791bb688d9fd12c85a311968fba",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.0.7"
+      "version": "8.3.2"
     },
     "fixnum": {
       "dependency": "transitive",
@@ -560,11 +570,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_bloc",
-        "sha256": "153856bdaac302bbdc58a1d1403d50c40557254aa05eaeed40515d88a25a526b",
+        "sha256": "cf51747952201a455a1c840f8171d273be009b932c75093020f9af64f2123e38",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.0.0"
+      "version": "9.1.1"
     },
     "flutter_cache_manager": {
       "dependency": "transitive",
@@ -586,16 +596,6 @@
       "source": "hosted",
       "version": "0.6.0"
     },
-    "flutter_downloader": {
-      "dependency": "direct main",
-      "description": {
-        "name": "flutter_downloader",
-        "sha256": "b6da5495b6258aa7c243d0f0a5281e3430b385bccac11cc508f981e653b25aa6",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.11.8"
-    },
     "flutter_launcher_icons": {
       "dependency": "direct dev",
       "description": {
@@ -630,11 +630,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_rust_bridge",
-        "sha256": "e12415c3bce49bcbc3fed383f0ea41ad7d828f6cf0eccba0588ffa5a812fe522",
+        "sha256": "0ad5079de35d317650fec59b26cb4d0c116ebc2ce703a29f9367513b8a91c287",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.82.1"
+      "version": "2.5.0"
     },
     "flutter_svg": {
       "dependency": "transitive",
@@ -902,31 +902,31 @@
       "dependency": "transitive",
       "description": {
         "name": "just_audio_web",
-        "sha256": "0edb481ad4aa1ff38f8c40f1a3576013c3420bf6669b686fe661627d49bc606c",
+        "sha256": "9a98035b8b24b40749507687520ec5ab404e291d2b0937823ff45d92cb18d448",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.4.11"
+      "version": "0.4.13"
     },
     "leak_tracker": {
       "dependency": "transitive",
       "description": {
         "name": "leak_tracker",
-        "sha256": "3f87a60e8c63aecc975dda1ceedbc8f24de75f09e4856ea27daf8958f2f0ce05",
+        "sha256": "7bb2830ebd849694d1ec25bf1f44582d6ac531a57a365a803a6034ff751d2d06",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.0.5"
+      "version": "10.0.7"
     },
     "leak_tracker_flutter_testing": {
       "dependency": "transitive",
       "description": {
         "name": "leak_tracker_flutter_testing",
-        "sha256": "932549fb305594d82d7183ecd9fa93463e9914e1b67cacc34bc40906594a1806",
+        "sha256": "9491a714cca3667b60b5c420da8217e6de0d1ba7a5ec322fab01758f6998f379",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.5"
+      "version": "3.0.8"
     },
     "leak_tracker_testing": {
       "dependency": "transitive",
@@ -949,7 +949,7 @@
       "version": "2.1.1"
     },
     "logging": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "logging",
         "sha256": "623a88c9594aa774443aa3eb2d41807a48486b5613e67599fb4c41c0ad47c340",
@@ -1032,21 +1032,21 @@
       "dependency": "direct main",
       "description": {
         "name": "metadata_god",
-        "sha256": "cf13931c39eba0b9443d16e8940afdabee125bf08945f18d4c0d02bcae2a3317",
+        "sha256": "025d8149059f62f44108ab9d74ebd77aa8f0af98b238f3f25121a4711ee3e5d0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.2+1"
+      "version": "1.0.0"
     },
     "mime": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "mime",
-        "sha256": "2e123074287cc9fd6c09de8336dae606d1ddb88d9ac47358826db698c176a1f2",
+        "sha256": "41a20518f0cb1256669420fdba0cd90d21561e560ac240f26ef8322e45bb7ed6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.5"
+      "version": "2.0.0"
     },
     "modal_bottom_sheet": {
       "dependency": "direct main",
@@ -1348,16 +1348,6 @@
       "source": "hosted",
       "version": "1.3.0"
     },
-    "puppeteer": {
-      "dependency": "transitive",
-      "description": {
-        "name": "puppeteer",
-        "sha256": "de3f921154e5d336b14cdc05b674ac3db5701a5338f3cb0042868a5146f16e67",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.12.0"
-    },
     "receive_sharing_intent": {
       "dependency": "direct main",
       "description": {
@@ -1412,21 +1402,21 @@
       "dependency": "direct main",
       "description": {
         "name": "share_plus",
-        "sha256": "3ef39599b00059db0990ca2e30fca0a29d8b37aae924d60063f8e0184cf20900",
+        "sha256": "b2961506569e28948d75ec346c28775bb111986bb69dc6a20754a457e3d97fa0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.2.2"
+      "version": "11.0.0"
     },
     "share_plus_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "share_plus_platform_interface",
-        "sha256": "251eb156a8b5fa9ce033747d73535bf53911071f8d3b6f4f0b578505ce0d4496",
+        "sha256": "1032d392bc5d2095a77447a805aa3f804d2ae6a4d5eef5e6ebb3bd94c1bc19ef",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.0"
+      "version": "6.0.0"
     },
     "shelf": {
       "dependency": "transitive",
@@ -1438,16 +1428,6 @@
       "source": "hosted",
       "version": "1.4.1"
     },
-    "shelf_static": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shelf_static",
-        "sha256": "a41d3f53c4adf0f57480578c1d61d90342cd617de7fc8077b1304643c2d85c1e",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.2"
-    },
     "shelf_web_socket": {
       "dependency": "transitive",
       "description": {
@@ -1472,7 +1452,7 @@
       "dependency": "transitive",
       "description": "flutter",
       "source": "sdk",
-      "version": "0.0.99"
+      "version": "0.0.0"
     },
     "sliding_up_panel": {
       "dependency": "direct main",
@@ -1504,6 +1484,16 @@
       "source": "hosted",
       "version": "1.10.0"
     },
+    "sprintf": {
+      "dependency": "transitive",
+      "description": {
+        "name": "sprintf",
+        "sha256": "1fc9ffe69d4df602376b52949af107d8f5703b77cda567c4d7d86a0693120f23",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "7.0.0"
+    },
     "sqflite": {
       "dependency": "transitive",
       "description": {
@@ -1528,11 +1518,11 @@
       "dependency": "transitive",
       "description": {
         "name": "stack_trace",
-        "sha256": "73713990125a6d93122541237550ee3352a2d84baad52d375a4cad2eb9b7ce0b",
+        "sha256": "9f47fd3630d76be3ab26f0ee06d213679aa425996925ff3feffdec504931c377",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.11.1"
+      "version": "1.12.0"
     },
     "stream_channel": {
       "dependency": "transitive",
@@ -1558,11 +1548,11 @@
       "dependency": "transitive",
       "description": {
         "name": "string_scanner",
-        "sha256": "556692adab6cfa87322a115640c11f13cb77b3f076ddcc5d6ae3c20242bedcde",
+        "sha256": "688af5ed3402a4bde5b3a6c15fd768dbf2621a614950b17f04626c431ab3c4c3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.0"
+      "version": "1.3.0"
     },
     "string_similarity": {
       "dependency": "direct main",
@@ -1598,11 +1588,11 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "5b8a98dafc4d5c4c9c72d8b31ab2b23fc13422348d2997120294d3bac86b4ddb",
+        "sha256": "664d3a9a64782fcdeb83ce9c6b39e78fd2971d4e37827b9b06c3aa1edc5e760c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.2"
+      "version": "0.7.3"
     },
     "time": {
       "dependency": "transitive",
@@ -1624,16 +1614,6 @@
       "source": "hosted",
       "version": "1.0.1"
     },
-    "tuple": {
-      "dependency": "transitive",
-      "description": {
-        "name": "tuple",
-        "sha256": "a97ce2013f240b2f3807bcbaf218765b6f301c3eff91092bcfa23a039e7dd151",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.2"
-    },
     "typed_data": {
       "dependency": "transitive",
       "description": {
@@ -1758,11 +1738,11 @@
       "dependency": "transitive",
       "description": {
         "name": "uuid",
-        "sha256": "648e103079f7c64a36dc7d39369cabb358d377078a051d6ae2ad3aa539519313",
+        "sha256": "a5be9ef6618a7ac1e964353ef476418026db906c4facdedaa299b7a2e71690ff",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.7"
+      "version": "4.5.1"
     },
     "vector_graphics": {
       "dependency": "transitive",
@@ -1808,11 +1788,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vm_service",
-        "sha256": "f652077d0bdf60abe4c1f6377448e8655008eef28f128bc023f7b5e8dfeb48fc",
+        "sha256": "f6be3ed8bd01289b34d679c2b62226f63c0e69f9fd2e50a6b3c1c729a961041b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "14.2.4"
+      "version": "14.3.0"
     },
     "watcher": {
       "dependency": "transitive",
@@ -1828,21 +1808,21 @@
       "dependency": "transitive",
       "description": {
         "name": "web",
-        "sha256": "97da13628db363c635202ad97068d47c5b8aa555808e7a9411963c533b449b27",
+        "sha256": "868d88a33d8a87b18ffc05f9f030ba328ffefba92d6c127917a2ba740f9cfe4a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.1"
+      "version": "1.1.1"
     },
     "web_socket_channel": {
       "dependency": "transitive",
       "description": {
         "name": "web_socket_channel",
-        "sha256": "58c6666b342a38816b2e7e50ed0f1e261959630becd4c879c4f26bfa14aa5a42",
+        "sha256": "d88238e5eac9a42bb43ca4e721edba3c08c6354d4a53063afaa568516217621b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.5"
+      "version": "2.4.0"
     },
     "win32": {
       "dependency": "transitive",
@@ -1909,15 +1889,15 @@
       "description": {
         "path": ".",
         "ref": "master",
-        "resolved-ref": "4230020b5ae6cbb19fb37666709f0e76e749c749",
+        "resolved-ref": "2803e2e8781e1e67e0473d49af92916fbc3e9eb8",
         "url": "https://github.com/HemantKArya/youtube_explode_dart.git"
       },
       "source": "git",
-      "version": "2.4.0-dev.1"
+      "version": "2.5.1"
     }
   },
   "sdks": {
-    "dart": ">=3.5.0 <4.0.0",
+    "dart": ">=3.6.2 <4.0.0",
     "flutter": ">=3.22.0"
   }
 }
diff --git a/pkgs/by-name/bl/bloomeetunes/update-gitHashes.py b/pkgs/by-name/bl/bloomeetunes/update-gitHashes.py
new file mode 100755
index 000000000000..ffa6feb66653
--- /dev/null
+++ b/pkgs/by-name/bl/bloomeetunes/update-gitHashes.py
@@ -0,0 +1,51 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3 nix-prefetch-git
+
+import json
+import subprocess
+import sys
+from pathlib import Path
+
+THIS_FOLDER = Path(__file__).parent.resolve()
+PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
+GIT_HASHES = THIS_FOLDER / "gitHashes.json"
+
+
+def fetch_git_hash(url: str, rev: str) -> str:
+    result = subprocess.run(
+        ["nix-prefetch-git", "--url", url, "--rev", rev],
+        capture_output=True,
+        text=True,
+        check=True,
+    )
+    return json.loads(result.stdout)["hash"]
+
+
+def main() -> None:
+    if not PUBSPEC_LOCK.exists():
+        sys.exit(1)
+    try:
+        data = json.loads(PUBSPEC_LOCK.read_text())
+    except json.JSONDecodeError:
+        sys.exit(1)
+    output: dict[str, str] = {}
+    for name, info in data.get("packages", {}).items():
+        if info.get("source") != "git":
+            continue
+        desc = info.get("description")
+        if not isinstance(desc, dict):
+            continue
+        url = desc.get("url")
+        rev = desc.get("resolved-ref")
+        if not (isinstance(url, str) and isinstance(rev, str)):
+            continue
+        try:
+            package_hash = fetch_git_hash(url, rev)
+        except subprocess.CalledProcessError:
+            continue
+        output[name] = package_hash
+    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/bl/bloomeetunes/update.sh b/pkgs/by-name/bl/bloomeetunes/update.sh
index 75dd3934aff0..a322568abaee 100755
--- a/pkgs/by-name/bl/bloomeetunes/update.sh
+++ b/pkgs/by-name/bl/bloomeetunes/update.sh
@@ -1,24 +1,25 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl gnused jq yq nix bash coreutils common-updater-scripts
+#!nix-shell -i bash -p curl gnused gnugrep jq yq-go bash nix-update
 
 set -eou pipefail
 
-ROOT="$(dirname "$(readlink -f "$0")")"
+PACKAGE_DIR=$(realpath "$(dirname "$0")")
 
 latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/HemantKArya/BloomeeTunes/releases/latest | jq --raw-output .tag_name)
 latestVersion=$(echo "$latestTag" | sed 's/^v//' | grep -o '^[^+]*')
 RunNumber=$(echo "$latestTag" | grep -o '[^+]*$')
 
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; bloomeetunes.version or (lib.getVersion bloomeetunes)" | tr -d '"')
+currentVersion=$(nix eval --raw --file . bloomeetunes.version)
 
 if [[ "$currentVersion" == "$latestVersion" ]]; then
     echo "package is up-to-date: $currentVersion"
     exit 0
 fi
 
-sed -i "s/\(tag = \"v\${version}+\)[0-9]\+/\1${RunNumber}/" "$ROOT/package.nix"
+sed -i "s/\(tag = \"v\${version}+\)[0-9]\+/\1${RunNumber}/" "$PACKAGE_DIR/package.nix"
 
-hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri $(nix-prefetch-url --unpack "https://github.com/HemantKArya/BloomeeTunes/archive/refs/tags/${latestTag}.tar.gz"))
-update-source-version bloomeetunes $latestVersion $hash
+nix-update bloomeetunes --version $latestVersion
 
-curl https://raw.githubusercontent.com/HemantKArya/BloomeeTunes/${latestTag}/pubspec.lock | yq . >$ROOT/pubspec.lock.json
+curl https://raw.githubusercontent.com/HemantKArya/BloomeeTunes/${latestTag}/pubspec.lock | yq eval --output-format=json --prettyPrint >$PACKAGE_DIR/pubspec.lock.json
+
+$PACKAGE_DIR/update-gitHashes.py
