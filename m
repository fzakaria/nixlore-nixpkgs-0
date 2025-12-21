From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] jetbrains: source builds: fetch latest versions
Date: Sun, 21 Dec 2025 16:04:04 +0000
Message-ID: <472992.patch.6774bc94842c@nixpkgs.nixlore.dev>
In-Reply-To: <472992@nixpkgs.nixlore.dev>
References: <472992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472992/commits/6774bc94842ce802b91742f2fdbe2dbfd990d3fa
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/bin/update_bin.py       | 32 ++++---
 .../editors/jetbrains/bin/versions.json       | 68 ---------------
 pkgs/applications/editors/jetbrains/ides.json | 19 ++++
 pkgs/applications/editors/jetbrains/readme.md |  4 +-
 .../editors/jetbrains/source/update.py        | 86 ++++++++++++++++---
 5 files changed, 113 insertions(+), 96 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/update_bin.py b/pkgs/applications/editors/jetbrains/bin/update_bin.py
index 9bea31731589..8e55fba69315 100755
--- a/pkgs/applications/editors/jetbrains/bin/update_bin.py
+++ b/pkgs/applications/editors/jetbrains/bin/update_bin.py
@@ -13,6 +13,7 @@ from packaging import version
 
 updates_url = "https://www.jetbrains.com/updates/updates.xml"
 current_path = pathlib.Path(__file__).parent
+ides_file_path = current_path.joinpath("..").joinpath("ides.json").resolve()
 versions_file_path = current_path.joinpath("versions.json").resolve()
 fromVersions = {}
 toVersions = {}
@@ -72,8 +73,8 @@ def get_url(template, version_or_build_number, version_number):
     return None
 
 
-def update_product(name, product):
-    update_channel = product["update-channel"]
+def update_product(name, ide, version_info):
+    update_channel = ide["updateChannel"]
     logging.info("Updating %s", name)
     channel = channels.get(update_channel)
     if channel is None:
@@ -93,17 +94,17 @@ def update_product(name, product):
             else:
                 version_or_build_number = new_build_number
             version_number = new_version.split(' ')[0]
-            download_url = get_url(product["url-template"], version_or_build_number, version_number)
+            download_url = get_url(version_info["url-template"], version_or_build_number, version_number)
             if not download_url:
                 raise Exception(f"No valid url for {name} version {version_or_build_number}")
-            product["url"] = download_url
-            if "sha256" not in product or product.get("build_number") != new_build_number:
-                fromVersions[name] = product["version"]
+            version_info["url"] = download_url
+            if "sha256" not in version_info or version_info.get("build_number") != new_build_number:
+                fromVersions[name] = version_info["version"]
                 toVersions[name] = new_version
                 logging.info("Found a newer version %s with build number %s.", new_version, new_build_number)
-                product["version"] = new_version
-                product["build_number"] = new_build_number
-                product["sha256"] = download_sha256(download_url)
+                version_info["version"] = new_version
+                version_info["build_number"] = new_build_number
+                version_info["sha256"] = download_sha256(download_url)
             else:
                 logging.info("Already at the latest version %s with build number %s.", new_version, new_build_number)
         except Exception as e:
@@ -112,16 +113,19 @@ def update_product(name, product):
             logging.warning("It may be out-of-date. Fix the error and rerun.")
 
 
-def update_products(products):
-    for name, product in products.items():
-        update_product(name, product)
+def update_products(versioned_products, ides):
+    for name, version_info in versioned_products.items():
+        update_product(name, ides[name], version_info)
 
 
 with open(versions_file_path, "r") as versions_file:
     versions = json.load(versions_file)
 
-for products in versions.values():
-    update_products(products)
+with open(ides_file_path, "r") as ides_file:
+    ides = json.load(ides_file)
+
+for versioned_products in versions.values():
+    update_products(versioned_products, ides)
 
 with open(versions_file_path, "w") as versions_file:
     json.dump(versions, versions_file, indent=2)
diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 105dec49dd4e..45b855093bf3 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -1,7 +1,6 @@
 {
   "x86_64-linux": {
     "aqua": {
-      "update-channel": "Aqua RELEASE",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}.tar.gz",
       "version": "2024.3.2",
       "sha256": "de073e8a3734a2c4ef984b3e1bd68f5de72a6180e73400889510439ac3f419aa",
@@ -9,7 +8,6 @@
       "build_number": "243.23654.154"
     },
     "clion": {
-      "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
       "version": "2025.2.5",
       "sha256": "91474a3c35a9b3d50f43f0549098317b65aa881f2f80c3345f8dee7587d31f9e",
@@ -17,7 +15,6 @@
       "build_number": "252.28238.22"
     },
     "datagrip": {
-      "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
       "version": "2025.3",
       "sha256": "010ad3a676cfe984e7498d1eb4f84686d7a110acbde4f9d288f53967255340e6",
@@ -25,7 +22,6 @@
       "build_number": "253.28294.259"
     },
     "dataspell": {
-      "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
       "version": "2025.2.3",
       "sha256": "1e4bc499da1ce8c63e8a4526159c20ef8a797315dc6d3ab4c8eb109f323faba6",
@@ -33,7 +29,6 @@
       "build_number": "252.27397.129"
     },
     "gateway": {
-      "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
       "version": "2025.2.5",
       "sha256": "5a84a4dbc5fc1aa03fa1bf142e1eae51e265f6d17ec38c50932b83e629a4366c",
@@ -41,7 +36,6 @@
       "build_number": "252.28238.6"
     },
     "goland": {
-      "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
       "version": "2025.2.5",
       "sha256": "7b748b7f5af267e8bd4d90d44bbeea8cb58b262115d884d2cd567af8d9d753c1",
@@ -49,7 +43,6 @@
       "build_number": "252.28238.32"
     },
     "idea-community": {
-      "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
       "version": "2025.2.5",
       "sha256": "995c334cc3e143f13467abafef07a1ccf7d06275512bb6f4c91123948786ab7c",
@@ -57,7 +50,6 @@
       "build_number": "252.28238.7"
     },
     "idea": {
-      "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
       "version": "2025.2.5",
       "sha256": "dc92cd3850ba256d2cb1c9d884f9579f613f6fa747f628361458d21f66687393",
@@ -65,7 +57,6 @@
       "build_number": "252.28238.7"
     },
     "mps": {
-      "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
       "version": "2025.2.1",
       "sha256": "cfbe530d0385cf3e9ccc2f18f43db25525e0024abdbcd3203bd66fb77fc6f3b4",
@@ -73,7 +64,6 @@
       "build_number": "252.26199.587"
     },
     "phpstorm": {
-      "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
       "version": "2025.2.5",
       "sha256": "4f102bb85add2527e46695f3b866c0e315423e19bc45e0adb0de0fe577a1efe6",
@@ -82,7 +72,6 @@
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
-      "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
       "version": "2025.2.5",
       "sha256": "7f49a014f53f0f6f7c46f6710b131f390302287f4046b606331d88081cdb551f",
@@ -90,7 +79,6 @@
       "build_number": "252.28238.29"
     },
     "pycharm": {
-      "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-{version}.tar.gz",
       "version": "2025.2.5",
       "sha256": "b1e47419e5844c38e7a7a9be9e5260c75cea6aa8423f2584dc1727f792d5feb4",
@@ -98,7 +86,6 @@
       "build_number": "252.28238.29"
     },
     "rider": {
-      "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
       "version": "2025.3.0.3",
       "sha256": "f09d5e060df110316e8abdedc397e6475e5d46d3f99b422d06de69f6e7025dbc",
@@ -106,7 +93,6 @@
       "build_number": "253.28294.237"
     },
     "ruby-mine": {
-      "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
       "version": "2025.2.5",
       "sha256": "9d42262fa938e072a83828bd643c6d702b07e4a45c095315500a2a60d7bb805c",
@@ -114,7 +100,6 @@
       "build_number": "252.28238.3"
     },
     "rust-rover": {
-      "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
       "version": "2025.2.5",
       "sha256": "01ec30397ec61ac6dcb66cb037ea69b2be8a7e079020e50513f2e1e102ccfc84",
@@ -122,7 +107,6 @@
       "build_number": "252.28238.28"
     },
     "webstorm": {
-      "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
       "version": "2025.2.5",
       "sha256": "535167a94350f355e8d4b63624df25c9eca58e5f570df596c7ca8ab630f3c485",
@@ -130,7 +114,6 @@
       "build_number": "252.28238.10"
     },
     "writerside": {
-      "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}.tar.gz",
       "version": "2024.3 EAP",
       "sha256": "d49e58020d51ec4ccdbdffea5d42b5a2d776a809fc00789cef5abda7b23bd3f6",
@@ -140,7 +123,6 @@
   },
   "aarch64-linux": {
     "aqua": {
-      "update-channel": "Aqua RELEASE",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}-aarch64.tar.gz",
       "version": "2024.3.2",
       "sha256": "d2a3c781756a83ccea63dc6d9aebf85f819de1edb5bcd4e5a1a161eaa0779c84",
@@ -148,7 +130,6 @@
       "build_number": "243.23654.154"
     },
     "clion": {
-      "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
       "version": "2025.2.5",
       "sha256": "bff9d778fdfa41dc69019f05b01a9f242caa4406432f63b9d599799790f62655",
@@ -156,7 +137,6 @@
       "build_number": "252.28238.22"
     },
     "datagrip": {
-      "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
       "version": "2025.3",
       "sha256": "52a2e70f8903ee70ceb7fd45216f5d3ac35718ba066b30cb084c6bcacf9a5098",
@@ -164,7 +144,6 @@
       "build_number": "253.28294.259"
     },
     "dataspell": {
-      "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
       "version": "2025.2.3",
       "sha256": "4bebb406617b4179791d4b6560dc50355760773ef37f6ce9f27bd0d1fd638750",
@@ -172,7 +151,6 @@
       "build_number": "252.27397.129"
     },
     "gateway": {
-      "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.tar.gz",
       "version": "2025.2.5",
       "sha256": "62cb3723786e66aec656561cc37f31bf232346be303184e3e73018e85b252430",
@@ -180,7 +158,6 @@
       "build_number": "252.28238.6"
     },
     "goland": {
-      "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
       "version": "2025.2.5",
       "sha256": "c9bdfe1a106c470ee335d779ab59f61898098d4769dac8c2975113dba6d8dcf5",
@@ -188,7 +165,6 @@
       "build_number": "252.28238.32"
     },
     "idea-community": {
-      "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
       "version": "2025.2.5",
       "sha256": "4c57a783f31ee6f2c82d8c43bb5d0334a9afbc8bfb4542e732048c41f61e63a0",
@@ -196,7 +172,6 @@
       "build_number": "252.28238.7"
     },
     "idea": {
-      "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
       "version": "2025.2.5",
       "sha256": "6203b9dbc2461abc59604a7fb319d8e06948b2886489ae03499e98f4c1a0a57c",
@@ -204,7 +179,6 @@
       "build_number": "252.28238.7"
     },
     "mps": {
-      "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
       "version": "2025.2.1",
       "sha256": "cfbe530d0385cf3e9ccc2f18f43db25525e0024abdbcd3203bd66fb77fc6f3b4",
@@ -212,7 +186,6 @@
       "build_number": "252.26199.587"
     },
     "phpstorm": {
-      "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
       "version": "2025.2.5",
       "sha256": "9dbf2ef4f69039f82ed1c4f279a22d5e1cb88051bcf5670e7c4d5bf0263295e9",
@@ -221,7 +194,6 @@
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
-      "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
       "version": "2025.2.5",
       "sha256": "67b61a3e788b043d93b3cc3e0dd3cea350e6d170402fd94adaf792cfc57e5462",
@@ -229,7 +201,6 @@
       "build_number": "252.28238.29"
     },
     "pycharm": {
-      "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-{version}-aarch64.tar.gz",
       "version": "2025.2.5",
       "sha256": "7037672c6913f643ec4979ca5f16791588e001ffd39f830d874587f79e358be2",
@@ -237,7 +208,6 @@
       "build_number": "252.28238.29"
     },
     "rider": {
-      "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
       "version": "2025.3.0.3",
       "sha256": "eb3727a2c4159e185b839b0ee0c2ee7383d4bc5a8ef3c1f41dbd59ae7cb705d6",
@@ -245,7 +215,6 @@
       "build_number": "253.28294.237"
     },
     "ruby-mine": {
-      "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
       "version": "2025.2.5",
       "sha256": "1dd8720dbb32a9ae6ed9856834baf5242aa8296ed179fee3e5b7be432f993155",
@@ -253,7 +222,6 @@
       "build_number": "252.28238.3"
     },
     "rust-rover": {
-      "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
       "version": "2025.2.5",
       "sha256": "8e424e01a38faebbfd7fa36cdae51e233551f921a666e36a0a0a6a04e686fa0a",
@@ -261,7 +229,6 @@
       "build_number": "252.28238.28"
     },
     "webstorm": {
-      "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
       "version": "2025.2.5",
       "sha256": "d4a474c7434878906ed9d3c92572ac61c6fe8eb7dc48653677e2ead1785f4551",
@@ -269,7 +236,6 @@
       "build_number": "252.28238.10"
     },
     "writerside": {
-      "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}-aarch64.tar.gz",
       "version": "2024.3 EAP",
       "sha256": "6067f6f73c4a178e2d0ae42bd18669045d85b5b5ed2c9115c2488ba7aa2a3d88",
@@ -279,7 +245,6 @@
   },
   "x86_64-darwin": {
     "aqua": {
-      "update-channel": "Aqua RELEASE",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}.dmg",
       "version": "2024.3.2",
       "sha256": "423d492e9849beb7edbbd1771650a04e8df9f469bf1789b41bc5878c84cee393",
@@ -287,7 +252,6 @@
       "build_number": "243.23654.154"
     },
     "clion": {
-      "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
       "version": "2025.2.5",
       "sha256": "234b93f26fbb411393dbfd7d1084ff8e8d35b745778d4b9ed1ecba670dafe0fb",
@@ -295,7 +259,6 @@
       "build_number": "252.28238.22"
     },
     "datagrip": {
-      "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
       "version": "2025.3",
       "sha256": "4a92e083ddc6edb7ff1639705d6bd3cf8d47d960659a9aa71e19b95fafad8d07",
@@ -303,7 +266,6 @@
       "build_number": "253.28294.259"
     },
     "dataspell": {
-      "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
       "version": "2025.2.3",
       "sha256": "7d1a60c4367a1e1bd43aec494177c4c30744cb5bf904a3c71d2a3d13439a7b12",
@@ -311,7 +273,6 @@
       "build_number": "252.27397.129"
     },
     "gateway": {
-      "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
       "version": "2025.2.5",
       "sha256": "a0a4314c5f08331a82420580bf3e26df19b52573cda3ecac354d8ac49caf191d",
@@ -319,7 +280,6 @@
       "build_number": "252.28238.6"
     },
     "goland": {
-      "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
       "version": "2025.2.5",
       "sha256": "b900b868b748b78c01c5da949e8bcc0df277caa2e3efcc50898641aadaf485f2",
@@ -327,7 +287,6 @@
       "build_number": "252.28238.32"
     },
     "idea-community": {
-      "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
       "version": "2025.2.5",
       "sha256": "ff48a1e60869342a91db867fa482a49d4cdf38476496911c109f34a7e8d6523d",
@@ -335,7 +294,6 @@
       "build_number": "252.28238.7"
     },
     "idea": {
-      "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
       "version": "2025.2.5",
       "sha256": "c0d6731d60bdcdaaea5c0474c296e39cc336f424da872c6ed022e8f139d779ee",
@@ -343,7 +301,6 @@
       "build_number": "252.28238.7"
     },
     "mps": {
-      "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos.dmg",
       "version": "2025.2.1",
       "sha256": "e0b2644918ffe76b10001fc7904a58b2ec88cda2d317b10508d3bac784a490b2",
@@ -351,7 +308,6 @@
       "build_number": "252.26199.587"
     },
     "phpstorm": {
-      "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
       "version": "2025.2.5",
       "sha256": "2a765be05bd2176899297ba0599735c2a13d1065e9d65895a6ead7ed850f0254",
@@ -360,7 +316,6 @@
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
-      "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
       "version": "2025.2.5",
       "sha256": "08ba97a278031ff1942ddefb18d8acf7582f0bb4a28ccdf5d65721bfb80ca456",
@@ -368,7 +323,6 @@
       "build_number": "252.28238.29"
     },
     "pycharm": {
-      "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-{version}.dmg",
       "version": "2025.2.5",
       "sha256": "00eccdeb39bd8eeaed1b98ad99f542fbc3851389f9e7d19355d05dfd979eb669",
@@ -376,7 +330,6 @@
       "build_number": "252.28238.29"
     },
     "rider": {
-      "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
       "version": "2025.3.0.3",
       "sha256": "e8261d30d549f1809228c84e4b31d2cae337cb7bc35cd6da4e0f801e4d2f52db",
@@ -384,7 +337,6 @@
       "build_number": "253.28294.237"
     },
     "ruby-mine": {
-      "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
       "version": "2025.2.5",
       "sha256": "7dedc215b849194f8814380a4e622e117346fb52fc3f102bfa53332d33c9433b",
@@ -392,7 +344,6 @@
       "build_number": "252.28238.3"
     },
     "rust-rover": {
-      "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
       "version": "2025.2.5",
       "sha256": "1f149d98d41b3929e3e920d5465eaa9963312d93f106d8821d0c51721ae2609c",
@@ -400,7 +351,6 @@
       "build_number": "252.28238.28"
     },
     "webstorm": {
-      "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
       "version": "2025.2.5",
       "sha256": "1f3779bf695758e830126a95734360bd640794ec278c250fad9a71969de4ee39",
@@ -408,7 +358,6 @@
       "build_number": "252.28238.10"
     },
     "writerside": {
-      "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}.dmg",
       "version": "2024.3 EAP",
       "sha256": "0c78b8035497c855aea5666256716778abd46dadf68f51e4f91c0db01f62b280",
@@ -418,7 +367,6 @@
   },
   "aarch64-darwin": {
     "aqua": {
-      "update-channel": "Aqua RELEASE",
       "url-template": "https://download.jetbrains.com/aqua/aqua-{version}-aarch64.dmg",
       "version": "2024.3.2",
       "sha256": "43974cdbbb71aaf5bfcfaf2cfd0e69e9920dda3973e64671936c1d52b267494d",
@@ -426,7 +374,6 @@
       "build_number": "243.23654.154"
     },
     "clion": {
-      "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
       "version": "2025.2.5",
       "sha256": "b0496540a133c82c64ac959f1d4542fe331bd63403fd230e23adf4bc957c84af",
@@ -434,7 +381,6 @@
       "build_number": "252.28238.22"
     },
     "datagrip": {
-      "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
       "version": "2025.3",
       "sha256": "16a5df01852648a82082fb667bbed6fcb43e15ef9a91e35a0be422dd37d07180",
@@ -442,7 +388,6 @@
       "build_number": "253.28294.259"
     },
     "dataspell": {
-      "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
       "version": "2025.2.3",
       "sha256": "ad8a2d8403c7d44f66d0905ab6d28a3e888e78b9cc140725e7ca744257c6ce58",
@@ -450,7 +395,6 @@
       "build_number": "252.27397.129"
     },
     "gateway": {
-      "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
       "version": "2025.2.5",
       "sha256": "af0a82a46ecad837ee6c86d97623e58d377eed7d5ee56c7af5765071e0b0c12e",
@@ -458,7 +402,6 @@
       "build_number": "252.28238.6"
     },
     "goland": {
-      "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
       "version": "2025.2.5",
       "sha256": "91faea3e0aff80e16a27cacaec1c39ef13eac2b3da1b0f0aa1af667be96f4c78",
@@ -466,7 +409,6 @@
       "build_number": "252.28238.32"
     },
     "idea-community": {
-      "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
       "version": "2025.2.5",
       "sha256": "52065492d433f0ea9df4debd5f0683154ab4dab5846394cabc8a49903d70e5bc",
@@ -474,7 +416,6 @@
       "build_number": "252.28238.7"
     },
     "idea": {
-      "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
       "version": "2025.2.5",
       "sha256": "6ec8cf520556c75e91a3cae1c54f464dee3609c4d7efef3bb307b129c7d9cb63",
@@ -482,7 +423,6 @@
       "build_number": "252.28238.7"
     },
     "mps": {
-      "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos-aarch64.dmg",
       "version": "2025.2.1",
       "url": "https://download.jetbrains.com/mps/2025.2/MPS-2025.2.1-macos-aarch64.dmg",
@@ -490,7 +430,6 @@
       "build_number": "252.26199.587"
     },
     "phpstorm": {
-      "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
       "version": "2025.2.5",
       "sha256": "8320ce229c03277f53a836bc19b796e9241bb00e3e40d4f048290baa27aa9a90",
@@ -499,7 +438,6 @@
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
-      "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
       "version": "2025.2.5",
       "sha256": "040a4ed6bb7563972d844c450f615d0d11385e524fbbfdbfc9fc68d78811e994",
@@ -507,7 +445,6 @@
       "build_number": "252.28238.29"
     },
     "pycharm": {
-      "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-{version}-aarch64.dmg",
       "version": "2025.2.5",
       "sha256": "71da1283259bc59897e5bb43c6c3771a72d026419ed4d79192889ea3885ac0de",
@@ -515,7 +452,6 @@
       "build_number": "252.28238.29"
     },
     "rider": {
-      "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
       "version": "2025.3.0.3",
       "sha256": "ff03408013ce86ffd437204d635401a4ca673ee15596e3d93cd9c69e63e7e7c3",
@@ -523,7 +459,6 @@
       "build_number": "253.28294.237"
     },
     "ruby-mine": {
-      "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
       "version": "2025.2.5",
       "sha256": "8527cb286ea5d9cd612538cb55354dc689b7f7fe5ec0b81a8f1a4a2279e94351",
@@ -531,7 +466,6 @@
       "build_number": "252.28238.3"
     },
     "rust-rover": {
-      "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
       "version": "2025.2.5",
       "sha256": "7927f48c24ff1e9b235f3f6bbcd74fb1fad907035146a04c55ef62ccdf90c087",
@@ -539,7 +473,6 @@
       "build_number": "252.28238.28"
     },
     "webstorm": {
-      "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
       "version": "2025.2.5",
       "sha256": "729d519244a4be15add4b0963ebf84fb9c3f3f2f7d1eab3ad925ef79fe359773",
@@ -547,7 +480,6 @@
       "build_number": "252.28238.10"
     },
     "writerside": {
-      "update-channel": "Writerside EAP",
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}-aarch64.dmg",
       "version": "2024.3 EAP",
       "sha256": "9d86ef50b4c6d2a07d236219e9b05c0557241fb017d52ac395719bdb425130f5",
diff --git a/pkgs/applications/editors/jetbrains/ides.json b/pkgs/applications/editors/jetbrains/ides.json
index 49f2710ede97..ffe3240f5c09 100644
--- a/pkgs/applications/editors/jetbrains/ides.json
+++ b/pkgs/applications/editors/jetbrains/ides.json
@@ -1,6 +1,7 @@
 {
   "aqua": {
     "product": "Aqua",
+    "updateChannel": "Aqua RELEASE",
     "wmClass": "jetbrains-aqua",
     "meta": {
       "isOpenSource": false,
@@ -12,6 +13,7 @@
   },
   "clion": {
     "product": "CLion",
+    "updateChannel": "CLion RELEASE",
     "wmClass": "jetbrains-clion",
     "meta": {
       "isOpenSource": false,
@@ -23,6 +25,7 @@
   },
   "datagrip": {
     "product": "DataGrip",
+    "updateChannel": "DataGrip RELEASE",
     "wmClass": "jetbrains-datagrip",
     "meta": {
       "isOpenSource": false,
@@ -34,6 +37,7 @@
   },
   "dataspell": {
     "product": "DataSpell",
+    "updateChannel": "DataSpell RELEASE",
     "wmClass": "jetbrains-dataspell",
     "meta": {
       "isOpenSource": false,
@@ -45,6 +49,7 @@
   },
   "gateway": {
     "product": "JetBrains Gateway",
+    "updateChannel": "Gateway RELEASE",
     "productShort": "Gateway",
     "wmClass": "jetbrains-gateway",
     "meta": {
@@ -57,6 +62,7 @@
   },
   "goland": {
     "product": "Goland",
+    "updateChannel": "GoLand RELEASE",
     "wmClass": "jetbrains-goland",
     "meta": {
       "isOpenSource": false,
@@ -68,6 +74,7 @@
   },
   "idea": {
     "product": "IntelliJ IDEA",
+    "updateChannel": "IntelliJ IDEA RELEASE",
     "productShort": "IDEA",
     "wmClass": "jetbrains-idea",
     "meta": {
@@ -80,6 +87,7 @@
   },
   "idea-community": {
     "product": "IntelliJ IDEA CE",
+    "updateChannel": "IntelliJ IDEA RELEASE",
     "productShort": "IDEA",
     "wmClass": "jetbrains-idea-ce",
     "meta": {
@@ -92,6 +100,7 @@
   },
   "idea-oss": {
     "product": "IntelliJ IDEA Open Source",
+    "updateChannel": "IntelliJ IDEA RELEASE",
     "productShort": "IDEA",
     "wmClass": "jetbrains-idea-ce",
     "meta": {
@@ -104,6 +113,7 @@
   },
   "mps": {
     "product": "MPS",
+    "updateChannel": "MPS RELEASE",
     "wmClass": "jetbrains-MPS",
     "meta": {
       "isOpenSource": false,
@@ -115,6 +125,7 @@
   },
   "phpstorm": {
     "product": "PhpStorm",
+    "updateChannel": "PhpStorm RELEASE",
     "wmClass": "jetbrains-phpstorm",
     "meta": {
       "isOpenSource": false,
@@ -127,6 +138,7 @@
   "pycharm": {
     "product": "PyCharm",
     "productShort": "PyCharm",
+    "updateChannel": "PyCharm RELEASE",
     "wmClass": "jetbrains-pycharm",
     "meta": {
       "isOpenSource": false,
@@ -139,6 +151,7 @@
   "pycharm-community": {
     "product": "PyCharm CE",
     "productShort": "PyCharm",
+    "updateChannel": "PyCharm RELEASE",
     "wmClass": "jetbrains-pycharm-ce",
     "meta": {
       "isOpenSource": true,
@@ -151,6 +164,7 @@
   "pycharm-oss": {
     "product": "PyCharm Open Source",
     "productShort": "PyCharm",
+    "updateChannel": "PyCharm RELEASE",
     "wmClass": "jetbrains-pycharm-ce",
     "meta": {
       "isOpenSource": true,
@@ -162,6 +176,7 @@
   },
   "rider": {
     "product": "Rider",
+    "updateChannel": "Rider RELEASE",
     "wmClass": "jetbrains-rider",
     "meta": {
       "isOpenSource": false,
@@ -173,6 +188,7 @@
   },
   "ruby-mine": {
     "product": "RubyMine",
+    "updateChannel": "RubyMine RELEASE",
     "wmClass": "jetbrains-rubymine",
     "meta": {
       "isOpenSource": false,
@@ -184,6 +200,7 @@
   },
   "rust-rover": {
     "product": "RustRover",
+    "updateChannel": "RustRover RELEASE",
     "wmClass": "jetbrains-rustrover",
     "meta": {
       "isOpenSource": false,
@@ -195,6 +212,7 @@
   },
   "webstorm": {
     "product": "WebStorm",
+    "updateChannel": "WebStorm RELEASE",
     "wmClass": "jetbrains-webstorm",
     "meta": {
       "isOpenSource": false,
@@ -206,6 +224,7 @@
   },
   "writerside": {
     "product": "Writerside",
+    "updateChannel": "Writerside EAP",
     "wmClass": "jetbrains-writerside",
     "meta": {
       "isOpenSource": false,
diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
index f234441ec402..4f472e467de8 100644
--- a/pkgs/applications/editors/jetbrains/readme.md
+++ b/pkgs/applications/editors/jetbrains/readme.md
@@ -24,12 +24,12 @@ The jdk is in `pkgs/development/compilers/jetbrains-jdk`.
 ## How to update stuff:
  - Run ./bin/update_bin.py, this will update binary IDEs and plugins, and automatically commit them
  - Source builds need a bit more effort, as they **aren't automated at the moment**:
-   - Run ./source/update.py ./source/sources.json ./bin/versions.json. This will update the source version to the version of their corresponding binary packages.
+   - Run ./source/update.py ./source/sources.json. This will update the source version to the latest available version.
    - Run these commands respectively:
      - `nix build .#jetbrains.idea-oss.src.src && ./source/build_maven.py source/idea_maven_artefacts.json result/` for IDEA
      - `nix build .#jetbrains.pycharm-oss.src.src && ./source/build_maven.py source/pycharm_maven_artefacts.json result/` for PyCharm
    - Update `brokenPlugins` timestamp and hash (from https://web.archive.org/web/*/https://plugins.jetbrains.com/files/brokenPlugins.json)
-   - Fill out `restarterHash` and `jpsHash` in `./source/sources.json` and make sure the Kotlin version used is correct.
+   - Make sure the Kotlin version used is correct.
    - Do a test build
    - If it succeeds, make a commit
    - Run ./plugins/update_plugins.py, this will update plugins and automatically commit them
diff --git a/pkgs/applications/editors/jetbrains/source/update.py b/pkgs/applications/editors/jetbrains/source/update.py
index 8a5678ac82c3..38c54155260e 100755
--- a/pkgs/applications/editors/jetbrains/source/update.py
+++ b/pkgs/applications/editors/jetbrains/source/update.py
@@ -1,13 +1,20 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 python3.pkgs.xmltodict nurl
+#! nix-shell -i python3 -p python3 python3.pkgs.packaging python3.pkgs.xmltodict python3.pkgs.requests nurl
 import os
 import subprocess
 import pprint
 import pathlib
+import requests
+import json
 from argparse import ArgumentParser
 from xmltodict import parse
 from json import dump, loads
 from sys import stdout
+from packaging import version
+
+UPDATES_URL = "https://www.jetbrains.com/updates/updates.xml"
+IDES_FILE_PATH = pathlib.Path(__file__).parent.joinpath("..").joinpath("ides.json").resolve()
+
 
 def convert_hash_to_sri(base32: str) -> str:
     result = subprocess.run(["nix-hash", "--to-sri", "--type", "sha256", base32], capture_output=True, check=True, text=True)
@@ -20,6 +27,38 @@ def ensure_is_list(x):
     return x
 
 
+def one_or_more(x):
+    return x if isinstance(x, list) else [x]
+
+
+# TODO: Code duplication to update_bin.py - eventually refactor or merge scripts
+def download_channels():
+    print(f"Checking for updates from {UPDATES_URL}")
+    updates_response = requests.get(UPDATES_URL)
+    updates_response.raise_for_status()
+    root = parse(updates_response.text)
+    products = root["products"]["product"]
+    return {
+        channel["@name"]: channel
+        for product in products
+        if "channel" in product
+        for channel in one_or_more(product["channel"])
+    }
+
+
+# TODO: Code duplication to update_bin.py - eventually refactor or merge scripts
+def build_version(build):
+    build_number = build["@fullNumber"] if "@fullNumber" in build else build["@number"]
+    return version.parse(build_number)
+
+
+# TODO: Code duplication to update_bin.py - eventually refactor or merge scripts
+def latest_build(channel):
+    builds = one_or_more(channel["build"])
+    latest = max(builds, key=build_version)
+    return latest
+
+
 def jar_repositories(root_path: str) -> list[str]:
     repositories = []
     file_contents = parse(open(root_path + "/.idea/jarRepositories.xml").read())
@@ -107,32 +146,55 @@ def generate_jps_hash(nixpkgs_path: str, root_path: str) -> str:
     '''], capture_output=True, check=True, text=True)
     return output.stdout.strip()
 
-def get_args() -> (str, str):
+
+def get_args() -> str:
     parser = ArgumentParser(
         description="Updates the IDEA / PyCharm source build infomations"
     )
     parser.add_argument("out", help="File to output json to")
-    parser.add_argument("path", help="Path to the bin/versions.json file")
     args = parser.parse_args()
-    return args.path, args.out
+    return args.out
+
+
+# TODO: Code duplication to update_bin.py - eventually refactor or merge scripts
+def get_latest_versions(channels: dict, ides: dict, name: str) -> (str, str):
+    update_channel = ides[name]['updateChannel']
+    print(f"Fetching latest {name} (channel: {update_channel}) release...")
+    channel = channels[update_channel]
+
+    build = latest_build(channel)
+    new_version = build["@version"]
+    new_build_number = ""
+    if "@fullNumber" not in build:
+        new_build_number = build["@number"]
+    else:
+        new_build_number = build["@fullNumber"]
+    version_number = new_version.split(' ')[0]
+
+    print(f"* Version: {version_number} - Build: {new_build_number}")
+    return version_number, new_build_number
 
 
 def main():
-    versions_path, out = get_args()
-    versions = loads(open(versions_path).read())
-    idea_data = versions['x86_64-linux']['idea']
-    pycharm_data = versions['x86_64-linux']['pycharm']
+    out = get_args()
 
     #                                     source<jetbr.<editr.<applc.<pkgs  <nixpkgs
     nixpkgs_path = pathlib.Path(__file__).parent.parent.parent.parent.parent.parent.resolve()
     assert nixpkgs_path.joinpath("pkgs").is_dir(), f"nixpkgs_path ({nixpkgs_path}) doesn't seem to point to the root of the repo, please check if things were moved."
 
+    channels = download_channels()
+    with open(IDES_FILE_PATH, "r") as ides_file:
+        ides = json.load(ides_file)
+
+    idea_version, idea_build = get_latest_versions(channels, ides, 'idea-oss')
+    pycharm_version, pycharm_build = get_latest_versions(channels, ides, 'pycharm-oss')
+
     result = { 'idea-oss': {}, 'pycharm-oss': {} }
-    result['idea-oss']['version'] = idea_data['version']
-    result['idea-oss']['buildNumber'] = idea_data['build_number']
+    result['idea-oss']['version'] = idea_version
+    result['idea-oss']['buildNumber'] = idea_build
     result['idea-oss']['buildType'] = 'idea'
-    result['pycharm-oss']['version'] = pycharm_data['version']
-    result['pycharm-oss']['buildNumber'] = pycharm_data['build_number']
+    result['pycharm-oss']['version'] = pycharm_version
+    result['pycharm-oss']['buildNumber'] = pycharm_build
     result['pycharm-oss']['buildType'] = 'pycharm'
     print('Fetching IDEA info...')
     result['idea-oss']['ideaHash'], ideaOutPath = prefetch_intellij_community('idea', result['idea-oss']['buildNumber'])
