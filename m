From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jetbrains: reimplement update scripts
Date: Tue, 30 Dec 2025 00:22:23 +0000
Message-ID: <475183.patch.55ca18efc6ef@nixpkgs.nixlore.dev>
In-Reply-To: <475183@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183/commits/55ca18efc6ef6d56ee4fb4cc0a6365b52892d7c0
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds `passthru.updateScript` to the IDEs for automatic updates and
rewrites all existing update scripts into one Python CLI app. This app
is re-using most of the existing scripts in some way:

- Most of `bin/update_bin.py` has been moved to
  `updater/jetbrains_nix_updater/fetcher.py`
- Most of `source/update.py` has been moved to
  `updater/jetbrains_nix_updater/update_src.py`
- `source/build_maven.py` has been moved almost as-is to
  `updater/jetbrains_nix_updater/update_src_maven.py`

Since we are now no longer using JSON files but Nix files directly, I
opted to use a simple "marker" approach for replacing things like
versions and URLs in the files. I didn't want to implement complicated
regex patterns like the `update-source-version` script does, it seemed
overkill and I wanted to keep things as simple as possible.

Co-Authored-By: Matt Sturgeon <matt@sturgeon.me.uk>
---
 .../editors/jetbrains/bin/update_bin.py       | 151 -----------
 .../editors/jetbrains/builder/default.nix     |   2 +
 .../editors/jetbrains/ides/aqua.nix           |   4 +
 .../editors/jetbrains/ides/clion.nix          |  12 +-
 .../editors/jetbrains/ides/datagrip.nix       |  12 +-
 .../editors/jetbrains/ides/dataspell.nix      |  12 +-
 .../editors/jetbrains/ides/gateway.nix        |  12 +-
 .../editors/jetbrains/ides/goland.nix         |  12 +-
 .../editors/jetbrains/ides/idea-community.nix |   4 +
 .../editors/jetbrains/ides/idea-oss.nix       |   2 +
 .../editors/jetbrains/ides/idea.nix           |  12 +-
 .../editors/jetbrains/ides/mps.nix            |  12 +-
 .../editors/jetbrains/ides/phpstorm.nix       |  12 +-
 .../jetbrains/ides/pycharm-community.nix      |   4 +
 .../editors/jetbrains/ides/pycharm-oss.nix    |   2 +
 .../editors/jetbrains/ides/pycharm.nix        |  12 +-
 .../editors/jetbrains/ides/rider.nix          |  12 +-
 .../editors/jetbrains/ides/ruby-mine.nix      |  12 +-
 .../editors/jetbrains/ides/rust-rover.nix     |  12 +-
 .../editors/jetbrains/ides/webstorm.nix       |  12 +-
 .../editors/jetbrains/ides/writerside.nix     |   4 +
 pkgs/applications/editors/jetbrains/readme.md |  37 ++-
 .../editors/jetbrains/source/build_maven.py   | 109 --------
 .../editors/jetbrains/source/update.py        | 236 ------------------
 .../updater/jetbrains_nix_updater/__init__.py |   0
 .../updater/jetbrains_nix_updater/config.py   |  49 ++++
 .../updater/jetbrains_nix_updater/fetcher.py  | 132 ++++++++++
 .../updater/jetbrains_nix_updater/ides.py     |  64 +++++
 .../jetbrains_nix_updater/update_bin.py       |  37 +++
 .../jetbrains_nix_updater/update_src.py       | 205 +++++++++++++++
 .../jetbrains_nix_updater/update_src_maven.py | 111 ++++++++
 .../updater/jetbrains_nix_updater/util.py     |  82 ++++++
 .../editors/jetbrains/updater/main.py         |  82 ++++++
 .../editors/jetbrains/updater/updateInfo.json | 127 ++++++++++
 34 files changed, 1033 insertions(+), 567 deletions(-)
 delete mode 100755 pkgs/applications/editors/jetbrains/bin/update_bin.py
 delete mode 100755 pkgs/applications/editors/jetbrains/source/build_maven.py
 delete mode 100755 pkgs/applications/editors/jetbrains/source/update.py
 create mode 100644 pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/__init__.py
 create mode 100644 pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/config.py
 create mode 100644 pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py
 create mode 100644 pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
 create mode 100644 pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
 create mode 100644 pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
 create mode 100644 pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py
 create mode 100644 pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
 create mode 100755 pkgs/applications/editors/jetbrains/updater/main.py
 create mode 100644 pkgs/applications/editors/jetbrains/updater/updateInfo.json

diff --git a/pkgs/applications/editors/jetbrains/bin/update_bin.py b/pkgs/applications/editors/jetbrains/bin/update_bin.py
deleted file mode 100755
index 2c6fdfe29eac..000000000000
--- a/pkgs/applications/editors/jetbrains/bin/update_bin.py
+++ /dev/null
@@ -1,151 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 python3.pkgs.packaging python3.pkgs.requests python3.pkgs.xmltodict
-import json
-import pathlib
-import logging
-import requests
-import subprocess
-import sys
-from urllib.error import HTTPError
-import urllib.request
-import xmltodict
-from packaging import version
-
-updates_url = "https://www.jetbrains.com/updates/updates.xml"
-current_path = pathlib.Path(__file__).parent
-ides_file_path = current_path.joinpath("..").joinpath("ides.json").resolve()
-versions_file_path = current_path.joinpath("versions.json").resolve()
-fromVersions = {}
-toVersions = {}
-
-logging.basicConfig(stream=sys.stdout, level=logging.DEBUG)
-
-
-def one_or_more(x):
-    return x if isinstance(x, list) else [x]
-
-
-def download_channels():
-    logging.info("Checking for updates from %s", updates_url)
-    updates_response = requests.get(updates_url)
-    updates_response.raise_for_status()
-    root = xmltodict.parse(updates_response.text)
-    products = root["products"]["product"]
-    return {
-        channel["@name"]: channel
-        for product in products
-        if "channel" in product
-        for channel in one_or_more(product["channel"])
-    }
-
-
-def build_version(build):
-    build_number = build["@fullNumber"] if "@fullNumber" in build else build["@number"]
-    return version.parse(build_number)
-
-
-def latest_build(channel):
-    builds = one_or_more(channel["build"])
-    latest = max(builds, key=build_version)
-    return latest
-
-
-def download_sha256(url):
-    url = f"{url}.sha256"
-    download_response = requests.get(url)
-    download_response.raise_for_status()
-    return download_response.content.decode('UTF-8').split(' ')[0]
-
-
-channels = download_channels()
-
-
-def get_url(template, version_or_build_number, version_number):
-    release = [str(n) for n in version.parse(version_number).release]
-    for k in range(len(release), 0, -1):
-        s = ".".join(release[0:k])
-        url = template.format(version=version_or_build_number, versionMajorMinor=s)
-        try:
-            if urllib.request.urlopen(url).getcode() == 200:
-                return url
-        except HTTPError:
-            pass
-    return None
-
-
-def update_product(name, ide, version_info):
-    update_channel = ide["updateChannel"]
-    logging.info("Updating %s", name)
-    channel = channels.get(update_channel)
-    if channel is None:
-        logging.error("Failed to find channel %s.", update_channel)
-        logging.error("Check that the update-channel in %s matches the name in %s", versions_file_path, updates_url)
-    else:
-        try:
-            build = latest_build(channel)
-            new_version = build["@version"]
-            new_build_number = ""
-            if "@fullNumber" not in build:
-                new_build_number = build["@number"]
-            else:
-                new_build_number = build["@fullNumber"]
-            if "EAP" not in channel["@name"]:
-                version_or_build_number = new_version
-            else:
-                version_or_build_number = new_build_number
-            version_number = new_version.split(' ')[0]
-            download_url = get_url(version_info["url-template"], version_or_build_number, version_number)
-            if not download_url:
-                raise Exception(f"No valid url for {name} version {version_or_build_number}")
-            version_info["url"] = download_url
-            if "sha256" not in version_info or version_info.get("build_number") != new_build_number:
-                fromVersions[name] = version_info["version"]
-                toVersions[name] = new_version
-                logging.info("Found a newer version %s with build number %s.", new_version, new_build_number)
-                version_info["version"] = new_version
-                version_info["build_number"] = new_build_number
-                version_info["sha256"] = download_sha256(download_url)
-            else:
-                logging.info("Already at the latest version %s with build number %s.", new_version, new_build_number)
-        except Exception as e:
-            logging.exception("Update failed:", exc_info=e)
-            logging.warning("Skipping %s due to the above error.", name)
-            logging.warning("It may be out-of-date. Fix the error and rerun.")
-
-
-def update_products(versioned_products, ides):
-    for name, version_info in versioned_products.items():
-        update_product(name, ides[name], version_info)
-
-
-with open(versions_file_path, "r") as versions_file:
-    versions = json.load(versions_file)
-
-with open(ides_file_path, "r") as ides_file:
-    ides = json.load(ides_file)
-
-for versioned_products in versions.values():
-    update_products(versioned_products, ides)
-
-with open(versions_file_path, "w") as versions_file:
-    json.dump(versions, versions_file, indent=2)
-    versions_file.write("\n")
-
-if len(toVersions) == 0:
-    # No Updates found
-    sys.exit(0)
-
-if len(toVersions) == 1:
-    commitMessage = ""
-else:
-    lowestVersion = min(fromVersions.values())
-    highestVersion = max(toVersions.values())
-    commitMessage = f"jetbrains: {lowestVersion} -> {highestVersion}"
-    commitMessage += "\n\n"
-
-for name in toVersions.keys():
-    commitMessage += f"jetbrains.{name}: {fromVersions[name]} -> {toVersions[name]}\n"
-
-# Commit the result
-logging.info("#### Committing changes... ####")
-subprocess.run(['git', 'commit', f'-m{commitMessage}', '--', f'{versions_file_path}'], check=True)
diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
index 3699859599ff..32787728e803 100644
--- a/pkgs/applications/editors/jetbrains/builder/default.nix
+++ b/pkgs/applications/editors/jetbrains/builder/default.nix
@@ -74,6 +74,8 @@ mkJetBrainsProductCore {
       fsnotifier
       ;
 
+    updateScript = ../updater/main.py;
+
     tests = {
       plugins = callPackage ../plugins/tests.nix { ideName = pname; };
     };
diff --git a/pkgs/applications/editors/jetbrains/ides/aqua.nix b/pkgs/applications/editors/jetbrains/ides/aqua.nix
index eb5eede14c11..8fc7c9a5d53c 100644
--- a/pkgs/applications/editors/jetbrains/ides/aqua.nix
+++ b/pkgs/applications/editors/jetbrains/ides/aqua.nix
@@ -10,6 +10,7 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/aqua/aqua-2024.3.2.tar.gz";
@@ -28,6 +29,7 @@ let
       sha256 = "43974cdbbb71aaf5bfcfaf2cfd0e69e9920dda3973e64671936c1d52b267494d";
     };
   };
+  # update-script-end: urls
 in
 mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -37,8 +39,10 @@ mkJetBrainsProduct {
   wmClass = "jetbrains-aqua";
   product = "Aqua";
 
+  # update-script-start: version
   version = "2024.3.2";
   buildNumber = "243.23654.154";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/clion.nix b/pkgs/applications/editors/jetbrains/ides/clion.nix
index a4ed87b7a76d..cf9ddaacea3e 100644
--- a/pkgs/applications/editors/jetbrains/ides/clion.nix
+++ b/pkgs/applications/editors/jetbrains/ides/clion.nix
@@ -18,24 +18,26 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/cpp/CLion-2025.3.1.tar.gz";
-      sha256 = "44ae3da5358ba010a62d55ab412b72f364c5dcd2c2dcd2004ae34b7463807bbd";
+      hash = "sha256-RK49pTWLoBCmLVWrQSty82TF3NLC3NIASuNLdGOAe70=";
     };
     aarch64-linux = {
       url = "https://download.jetbrains.com/cpp/CLion-2025.3.1-aarch64.tar.gz";
-      sha256 = "b96c38c3d2f7ff7b988d75c970fd0e90363e09b8273106defc9ae3defa868ed7";
+      hash = "sha256-uWw4w9L3/3uYjXXJcP0OkDY+CbgnMQbe/Jrj3vqGjtc=";
     };
     x86_64-darwin = {
       url = "https://download.jetbrains.com/cpp/CLion-2025.3.1.dmg";
-      sha256 = "9a8174c9229f9c86f86da1a8e2bdab52ffb369ea0781b57eb245703ebc8307e2";
+      hash = "sha256-moF0ySKfnIb4baGo4r2rUv+zaeoHgbV+skVwPryDB+I=";
     };
     aarch64-darwin = {
       url = "https://download.jetbrains.com/cpp/CLion-2025.3.1-aarch64.dmg";
-      sha256 = "11cae8aeb43d1870d96980f1d927ff545fabed989f3bf4e7327911b441e149f1";
+      hash = "sha256-EcrorrQ9GHDZaYDx2Sf/VF+r7ZifO/TnMnkRtEHhSfE=";
     };
   };
+  # update-script-end: urls
 in
 (mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -45,8 +47,10 @@ in
   wmClass = "jetbrains-clion";
   product = "CLion";
 
+  # update-script-start: version
   version = "2025.3.1";
   buildNumber = "253.29346.141";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/datagrip.nix b/pkgs/applications/editors/jetbrains/ides/datagrip.nix
index b0f7ca0be1f4..d27cd5a320b7 100644
--- a/pkgs/applications/editors/jetbrains/ides/datagrip.nix
+++ b/pkgs/applications/editors/jetbrains/ides/datagrip.nix
@@ -9,24 +9,26 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/datagrip/datagrip-2025.3.2.tar.gz";
-      sha256 = "cb6ed6475d21eb8d30754131bd24003c114096bfa84ffccf334dc11cf8ac60cc";
+      hash = "sha256-y27WR10h640wdUExvSQAPBFAlr+oT/zPM03BHPisYMw=";
     };
     aarch64-linux = {
       url = "https://download.jetbrains.com/datagrip/datagrip-2025.3.2-aarch64.tar.gz";
-      sha256 = "1a6feb3aa255dace332cc18b868593181b6ea62c3d9f0d36f90032ca0517d068";
+      hash = "sha256-Gm/rOqJV2s4zLMGLhoWTGBtupiw9nw02+QAyygUX0Gg=";
     };
     x86_64-darwin = {
       url = "https://download.jetbrains.com/datagrip/datagrip-2025.3.2.dmg";
-      sha256 = "0383a0a4f2fde583b62ea7d342e5718b0fa306fc8349541c75bec5ae841fb4fc";
+      hash = "sha256-A4OgpPL95YO2LqfTQuVxiw+jBvyDSVQcdb7FroQftPw=";
     };
     aarch64-darwin = {
       url = "https://download.jetbrains.com/datagrip/datagrip-2025.3.2-aarch64.dmg";
-      sha256 = "a7224548dc9da3863727b0c11cef9d613fd951d16baa016ca1407c56a9ec6964";
+      hash = "sha256-pyJFSNydo4Y3J7DBHO+dYT/ZUdFrqgFsoUB8VqnsaWQ=";
     };
   };
+  # update-script-end: urls
 in
 mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -36,8 +38,10 @@ mkJetBrainsProduct {
   wmClass = "jetbrains-datagrip";
   product = "DataGrip";
 
+  # update-script-start: version
   version = "2025.3.2";
   buildNumber = "253.29346.170";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/dataspell.nix b/pkgs/applications/editors/jetbrains/ides/dataspell.nix
index 4cbbf1d35c11..59476b2e850a 100644
--- a/pkgs/applications/editors/jetbrains/ides/dataspell.nix
+++ b/pkgs/applications/editors/jetbrains/ides/dataspell.nix
@@ -11,24 +11,26 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/python/dataspell-2025.3.1.tar.gz";
-      sha256 = "37f13426ce4f5d859d7db246f2328ccbad61adf361d43c784cb6932af6644c28";
+      hash = "sha256-N/E0Js5PXYWdfbJG8jKMy61hrfNh1Dx4TLaTKvZkTCg=";
     };
     aarch64-linux = {
       url = "https://download.jetbrains.com/python/dataspell-2025.3.1-aarch64.tar.gz";
-      sha256 = "40afd38cc704cdff2be89b9f0d67bdbcb1699d7b37b25d34d44d2d52ef6a46d3";
+      hash = "sha256-QK/TjMcEzf8r6JufDWe9vLFpnXs3sl001E0tUu9qRtM=";
     };
     x86_64-darwin = {
       url = "https://download.jetbrains.com/python/dataspell-2025.3.1.dmg";
-      sha256 = "388d956dd6243697a162c062c76b2fee4098f4f3405badb07a69ce6df7de6017";
+      hash = "sha256-OI2VbdYkNpehYsBix2sv7kCY9PNAW62wemnObffeYBc=";
     };
     aarch64-darwin = {
       url = "https://download.jetbrains.com/python/dataspell-2025.3.1-aarch64.dmg";
-      sha256 = "fe0d8ef15e6e36af0ea4361bd474f204ee5c307ef90af8ec833976a1dae5a5a3";
+      hash = "sha256-/g2O8V5uNq8OpDYb1HTyBO5cMH75Cvjsgzl2odrlpaM=";
     };
   };
+  # update-script-end: urls
 in
 mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -38,8 +40,10 @@ mkJetBrainsProduct {
   wmClass = "jetbrains-dataspell";
   product = "DataSpell";
 
+  # update-script-start: version
   version = "2025.3.1";
   buildNumber = "253.29346.157";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/gateway.nix b/pkgs/applications/editors/jetbrains/ides/gateway.nix
index 93c90f2ada89..64f41a18fb93 100644
--- a/pkgs/applications/editors/jetbrains/ides/gateway.nix
+++ b/pkgs/applications/editors/jetbrains/ides/gateway.nix
@@ -9,24 +9,26 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3.tar.gz";
-      sha256 = "90c8a54f619245a5435c343f94f39595ab59cd3cbada569e2b1e28bcacdbcb4a";
+      hash = "sha256-kMilT2GSRaVDXDQ/lPOVlatZzTy62laeKx4ovKzby0o=";
     };
     aarch64-linux = {
       url = "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3-aarch64.tar.gz";
-      sha256 = "204ed3f7262877d0a46aaf30c5bafb7216b4e9736bebee71425c993c18486af8";
+      hash = "sha256-IE7T9yYod9Ckaq8wxbr7cha06XNr6+5xQlyZPBhIavg=";
     };
     x86_64-darwin = {
       url = "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3.dmg";
-      sha256 = "282fd7f302d95adeed022f8d6c679d3292778f96205394af52dd090f6201f338";
+      hash = "sha256-KC/X8wLZWt7tAi+NbGedMpJ3j5YgU5SvUt0JD2IB8zg=";
     };
     aarch64-darwin = {
       url = "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3-aarch64.dmg";
-      sha256 = "b10cabda93c88d27bcc135a44a1fd98fe60fe8305606d6e75a0d5b736f0df274";
+      hash = "sha256-sQyr2pPIjSe8wTWkSh/Zj+YP6DBWBtbnWg1bc28N8nQ=";
     };
   };
+  # update-script-end: urls
 in
 mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -37,8 +39,10 @@ mkJetBrainsProduct {
   product = "JetBrains Gateway";
   productShort = "Gateway";
 
+  # update-script-start: version
   version = "2025.3";
   buildNumber = "253.28294.342";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/goland.nix b/pkgs/applications/editors/jetbrains/ides/goland.nix
index 41227662b9e3..3a2ee90fa1ff 100644
--- a/pkgs/applications/editors/jetbrains/ides/goland.nix
+++ b/pkgs/applications/editors/jetbrains/ides/goland.nix
@@ -9,24 +9,26 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/go/goland-2025.3.tar.gz";
-      sha256 = "6151856286ea546eb8af9aeb025772cee6bd57134f45494a818e8da20a8691c6";
+      hash = "sha256-YVGFYobqVG64r5rrAldyzua9VxNPRUlKgY6NogqGkcY=";
     };
     aarch64-linux = {
       url = "https://download.jetbrains.com/go/goland-2025.3-aarch64.tar.gz";
-      sha256 = "c530dd4bcc7a075a040b64859ecb34142c8fc0399625c5a13ae2d7a8f5974340";
+      hash = "sha256-xTDdS8x6B1oEC2SFnss0FCyPwDmWJcWhOuLXqPWXQ0A=";
     };
     x86_64-darwin = {
       url = "https://download.jetbrains.com/go/goland-2025.3.dmg";
-      sha256 = "e1df4f10b158c7788736559666244e994500a40db5b08661e2691357d269dbf4";
+      hash = "sha256-4d9PELFYx3iHNlWWZiROmUUApA21sIZh4mkTV9Jp2/Q=";
     };
     aarch64-darwin = {
       url = "https://download.jetbrains.com/go/goland-2025.3-aarch64.dmg";
-      sha256 = "d4ee20b5c3df6151d366d6cc9b06b915499ff0c1eb1184aab53a01078908ec89";
+      hash = "sha256-1O4gtcPfYVHTZtbMmwa5FUmf8MHrEYSqtToBB4kI7Ik=";
     };
   };
+  # update-script-end: urls
 in
 (mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -36,8 +38,10 @@ in
   wmClass = "jetbrains-goland";
   product = "Goland";
 
+  # update-script-start: version
   version = "2025.3";
   buildNumber = "253.28294.337";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/idea-community.nix b/pkgs/applications/editors/jetbrains/ides/idea-community.nix
index 41364d699f33..1e45499d2ea1 100644
--- a/pkgs/applications/editors/jetbrains/ides/idea-community.nix
+++ b/pkgs/applications/editors/jetbrains/ides/idea-community.nix
@@ -11,6 +11,7 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/idea/ideaIC-2025.2.5.tar.gz";
@@ -29,6 +30,7 @@ let
       sha256 = "52065492d433f0ea9df4debd5f0683154ab4dab5846394cabc8a49903d70e5bc";
     };
   };
+  # update-script-end: urls
 in
 mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -39,8 +41,10 @@ mkJetBrainsProduct {
   product = "IntelliJ IDEA CE";
   productShort = "IDEA";
 
+  # update-script-start: version
   version = "2025.2.5";
   buildNumber = "252.28238.7";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
index e95d2004b22b..f1f3ca2b348a 100644
--- a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
@@ -7,6 +7,7 @@
 }:
 let
   src = mkJetBrainsSource {
+    # update-script-start: source-args
     version = "2025.3.1";
     buildNumber = "253.29346.138";
     buildType = "idea";
@@ -32,6 +33,7 @@ let
       version = "2.2.20";
       hash = "sha256-+jGghK2+yq+YFm5zT7ob+WTgTiJnHXAjDtlZjOzSISQ=";
     };
+    # update-script-end: source-args
   };
 in
 mkJetBrainsProduct {
diff --git a/pkgs/applications/editors/jetbrains/ides/idea.nix b/pkgs/applications/editors/jetbrains/ides/idea.nix
index f8fe877221af..6d155928ff91 100644
--- a/pkgs/applications/editors/jetbrains/ides/idea.nix
+++ b/pkgs/applications/editors/jetbrains/ides/idea.nix
@@ -12,24 +12,26 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/idea/ideaIU-2025.3.1.tar.gz";
-      sha256 = "21e1b90b5ec684767a03498ba424ef3f9acc5dbf759cceefd5edd474f043ad6c";
+      hash = "sha256-IeG5C17GhHZ6A0mLpCTvP5rMXb91nM7v1e3UdPBDrWw=";
     };
     aarch64-linux = {
       url = "https://download.jetbrains.com/idea/ideaIU-2025.3.1-aarch64.tar.gz";
-      sha256 = "095711329d1e9c14641ba426e652d4dbd3885b27c9a046e44725ae677491e8c3";
+      hash = "sha256-CVcRMp0enBRkG6Qm5lLU29OIWyfJoEbkRyWuZ3SR6MM=";
     };
     x86_64-darwin = {
       url = "https://download.jetbrains.com/idea/ideaIU-2025.3.1.dmg";
-      sha256 = "adf5af3839e07ba6387bf0eca94df2f44c829023a1898170eacbc5cbafce0393";
+      hash = "sha256-rfWvODnge6Y4e/DsqU3y9EyCkCOhiYFw6svFy6/OA5M=";
     };
     aarch64-darwin = {
       url = "https://download.jetbrains.com/idea/ideaIU-2025.3.1-aarch64.dmg";
-      sha256 = "2137863cc3a5f4acd25ba38a82e004e935d3a94fa566f8e3851d6b8a8ac12777";
+      hash = "sha256-ITeGPMOl9KzSW6OKguAE6TXTqU+lZvjjhR1riorBJ3c=";
     };
   };
+  # update-script-end: urls
 in
 mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -40,8 +42,10 @@ mkJetBrainsProduct {
   product = "IntelliJ IDEA";
   productShort = "IDEA";
 
+  # update-script-start: version
   version = "2025.3.1";
   buildNumber = "253.29346.138";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/mps.nix b/pkgs/applications/editors/jetbrains/ides/mps.nix
index d8b99bd587a4..39538cc1bdd5 100644
--- a/pkgs/applications/editors/jetbrains/ides/mps.nix
+++ b/pkgs/applications/editors/jetbrains/ides/mps.nix
@@ -9,24 +9,26 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/mps/2025.3/MPS-2025.3.tar.gz";
-      sha256 = "c4023e52b4e17824d61d2768238619be14e5ae5735db533e3951647f377b6b79";
+      hash = "sha256-xAI+UrTheCTWHSdoI4YZvhTlrlc121M+OVFkfzd7a3k=";
     };
     aarch64-linux = {
       url = "https://download.jetbrains.com/mps/2025.3/MPS-2025.3.tar.gz";
-      sha256 = "c4023e52b4e17824d61d2768238619be14e5ae5735db533e3951647f377b6b79";
+      hash = "sha256-xAI+UrTheCTWHSdoI4YZvhTlrlc121M+OVFkfzd7a3k=";
     };
     x86_64-darwin = {
       url = "https://download.jetbrains.com/mps/2025.3/MPS-2025.3-macos.dmg";
-      sha256 = "c216008ca905efd9ab9271df9599ef38ecb66cba2c61482e7a56434ae3eddee6";
+      hash = "sha256-whYAjKkF79mrknHflZnvOOy2bLosYUguelZDSuPt3uY=";
     };
     aarch64-darwin = {
       url = "https://download.jetbrains.com/mps/2025.3/MPS-2025.3-macos-aarch64.dmg";
-      sha256 = "dc79c41ce851448f4862306173914eee1e63e230410ed65356498efd2d5f0444";
+      hash = "sha256-3HnEHOhRRI9IYjBhc5FO7h5j4jBBDtZTVkmO/S1fBEQ=";
     };
   };
+  # update-script-end: urls
 in
 mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -36,8 +38,10 @@ mkJetBrainsProduct {
   wmClass = "jetbrains-MPS";
   product = "MPS";
 
+  # update-script-start: version
   version = "2025.3";
   buildNumber = "253.28294.432";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/phpstorm.nix b/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
index 95fe52bfe133..a3053addba1e 100644
--- a/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
@@ -9,24 +9,26 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/webide/PhpStorm-2025.3.1.tar.gz";
-      sha256 = "fd8937ab6b79605cefc9917ffe6a08e05a6b7cc0256fa2178623d24ec322fa29";
+      hash = "sha256-/Yk3q2t5YFzvyZF//moI4FprfMAlb6IXhiPSTsMi+ik=";
     };
     aarch64-linux = {
       url = "https://download.jetbrains.com/webide/PhpStorm-2025.3.1-aarch64.tar.gz";
-      sha256 = "7648667f85b4c45928b04d4c26f22882a8aa65a787a64fa2f7affe51a1bc2a61";
+      hash = "sha256-dkhmf4W0xFkosE1MJvIogqiqZaeHpk+i96/+UaG8KmE=";
     };
     x86_64-darwin = {
       url = "https://download.jetbrains.com/webide/PhpStorm-2025.3.1.dmg";
-      sha256 = "11988bcee5d94b271ea67aeacd3e836029595a6cfebfec2659565fc18a4ad2d1";
+      hash = "sha256-EZiLzuXZSycepnrqzT6DYClZWmz+v+wmWVZfwYpK0tE=";
     };
     aarch64-darwin = {
       url = "https://download.jetbrains.com/webide/PhpStorm-2025.3.1-aarch64.dmg";
-      sha256 = "0453e0a6ee86c3cbf97b8c48f2826751d8085bf8211b541a04752621c5af16bc";
+      hash = "sha256-BFPgpu6Gw8v5e4xI8oJnUdgIW/ghG1QaBHUmIcWvFrw=";
     };
   };
+  # update-script-end: urls
 in
 mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -36,8 +38,10 @@ mkJetBrainsProduct {
   wmClass = "jetbrains-phpstorm";
   product = "PhpStorm";
 
+  # update-script-start: version
   version = "2025.3.1";
   buildNumber = "253.29346.151";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-community.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-community.nix
index 0aaaab19bfae..3c1523a4b7a2 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm-community.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm-community.nix
@@ -10,6 +10,7 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/python/pycharm-community-2025.2.5.tar.gz";
@@ -28,6 +29,7 @@ let
       sha256 = "040a4ed6bb7563972d844c450f615d0d11385e524fbbfdbfc9fc68d78811e994";
     };
   };
+  # update-script-end: urls
 in
 (mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -38,8 +40,10 @@ in
   product = "PyCharm CE";
   productShort = "PyCharm";
 
+  # update-script-start: version
   version = "2025.2.5";
   buildNumber = "252.28238.29";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
index 7fb26c93ba6a..b580eddec8bf 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
@@ -6,6 +6,7 @@
 }:
 let
   src = mkJetBrainsSource {
+    # update-script-start: source-args
     version = "2025.3.1";
     buildNumber = "253.29346.142";
     buildType = "pycharm";
@@ -31,6 +32,7 @@ let
       version = "2.2.20";
       hash = "sha256-+jGghK2+yq+YFm5zT7ob+WTgTiJnHXAjDtlZjOzSISQ=";
     };
+    # update-script-end: source-args
   };
 in
 (mkJetBrainsProduct {
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm.nix b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
index 385226f17fde..964150a0847f 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
@@ -10,24 +10,26 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/python/pycharm-2025.3.1.tar.gz";
-      sha256 = "933fd42d7cc2a76ad4ba23f9112294e4df013fa4c3362435a1e3368051c07391";
+      hash = "sha256-kz/ULXzCp2rUuiP5ESKU5N8BP6TDNiQ1oeM2gFHAc5E=";
     };
     aarch64-linux = {
       url = "https://download.jetbrains.com/python/pycharm-2025.3.1-aarch64.tar.gz";
-      sha256 = "2b6f5a430132773ea7caf3046f7763ea7a031dbfab6e1be72bdc86f3cc7a758b";
+      hash = "sha256-K29aQwEydz6nyvMEb3dj6noDHb+rbhvnK9yG88x6dYs=";
     };
     x86_64-darwin = {
       url = "https://download.jetbrains.com/python/pycharm-2025.3.1.dmg";
-      sha256 = "586c9eed67da609fc1e565a8bfc36eb155b23e5483d5dc6e9dcf8b5540f47fa5";
+      hash = "sha256-WGye7WfaYJ/B5WWov8NusVWyPlSD1dxunc+LVUD0f6U=";
     };
     aarch64-darwin = {
       url = "https://download.jetbrains.com/python/pycharm-2025.3.1-aarch64.dmg";
-      sha256 = "ec8e97856f00da902020c72b0f079cc10983de6bb4438292ea5faa1e5b0cb935";
+      hash = "sha256-7I6XhW8A2pAgIMcrDwecwQmD3mu0Q4KS6l+qHlsMuTU=";
     };
   };
+  # update-script-end: urls
 in
 (mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -38,8 +40,10 @@ in
   product = "PyCharm";
   productShort = "PyCharm";
 
+  # update-script-start: version
   version = "2025.3.1";
   buildNumber = "253.29346.142";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/rider.nix b/pkgs/applications/editors/jetbrains/ides/rider.nix
index f163c14b0039..fc59a6a7eca6 100644
--- a/pkgs/applications/editors/jetbrains/ides/rider.nix
+++ b/pkgs/applications/editors/jetbrains/ides/rider.nix
@@ -21,24 +21,26 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.1.tar.gz";
-      sha256 = "ba840f7c48da7f118cf57aa8c22df30120d16f175fbce3bec6a65590ed87f2e8";
+      hash = "sha256-uoQPfEjafxGM9Xqowi3zASDRbxdfvOO+xqZVkO2H8ug=";
     };
     aarch64-linux = {
       url = "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.1-aarch64.tar.gz";
-      sha256 = "19080fcdc48fa0f743ed60927b71975a3c478b805296161cfd8a0aa2c04c8f52";
+      hash = "sha256-GQgPzcSPoPdD7WCSe3GXWjxHi4BSlhYc/YoKosBMj1I=";
     };
     x86_64-darwin = {
       url = "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.1.dmg";
-      sha256 = "addd816dbdf130e2ef5e7dc184d7a8087f8bfbf6eba4e32ead2452069a49607d";
+      hash = "sha256-rd2Bbb3xMOLvXn3BhNeoCH+L+/brpOMurSRSBppJYH0=";
     };
     aarch64-darwin = {
       url = "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.1-aarch64.dmg";
-      sha256 = "d7080323412900f5d37270233e5a4c773011c6853d6031ce1f5e635c77511426";
+      hash = "sha256-1wgDI0EpAPXTcnAjPlpMdzARxoU9YDHOH15jXHdRFCY=";
     };
   };
+  # update-script-end: urls
 in
 (mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -48,8 +50,10 @@ in
   wmClass = "jetbrains-rider";
   product = "Rider";
 
+  # update-script-start: version
   version = "2025.3.1";
   buildNumber = "253.29346.144";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix b/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix
index 555d3c651ff4..15d85ec916bd 100644
--- a/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix
+++ b/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix
@@ -9,24 +9,26 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/ruby/RubyMine-2025.3.1.tar.gz";
-      sha256 = "e9eb2011ca2d5694c58c011690bf544d026e3a7c1c0c8de9bb37a18fa0cf8118";
+      hash = "sha256-6esgEcotVpTFjAEWkL9UTQJuOnwcDI3puzehj6DPgRg=";
     };
     aarch64-linux = {
       url = "https://download.jetbrains.com/ruby/RubyMine-2025.3.1-aarch64.tar.gz";
-      sha256 = "bf603c6a1ba1e618afdb70589648447cfce53b4daa7a0cc68073c1b77e727d55";
+      hash = "sha256-v2A8ahuh5hiv23BYlkhEfPzlO02qegzGgHPBt35yfVU=";
     };
     x86_64-darwin = {
       url = "https://download.jetbrains.com/ruby/RubyMine-2025.3.1.dmg";
-      sha256 = "4fce84983a6ace16d8479150b765280250a260b3d24fb37258d114000c6c1115";
+      hash = "sha256-T86EmDpqzhbYR5FQt2UoAlCiYLPST7NyWNEUAAxsERU=";
     };
     aarch64-darwin = {
       url = "https://download.jetbrains.com/ruby/RubyMine-2025.3.1-aarch64.dmg";
-      sha256 = "67f1aa674b90ec54ba21f3523ad940218f979befd7429e38ad822bc8146d16a4";
+      hash = "sha256-Z/GqZ0uQ7FS6IfNSOtlAIY+Xm+/XQp44rYIryBRtFqQ=";
     };
   };
+  # update-script-end: urls
 in
 mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -36,8 +38,10 @@ mkJetBrainsProduct {
   wmClass = "jetbrains-rubymine";
   product = "RubyMine";
 
+  # update-script-start: version
   version = "2025.3.1";
   buildNumber = "253.29346.140";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/rust-rover.nix b/pkgs/applications/editors/jetbrains/ides/rust-rover.nix
index 28cc83c5ed8d..db33c1a33087 100644
--- a/pkgs/applications/editors/jetbrains/ides/rust-rover.nix
+++ b/pkgs/applications/editors/jetbrains/ides/rust-rover.nix
@@ -15,24 +15,26 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/rustrover/RustRover-2025.3.1.tar.gz";
-      sha256 = "5a1b34e10a1c59eee30694236baa8233c7787580769381be01b4ccb09618ec89";
+      hash = "sha256-Whs04QocWe7jBpQja6qCM8d4dYB2k4G+AbTMsJYY7Ik=";
     };
     aarch64-linux = {
       url = "https://download.jetbrains.com/rustrover/RustRover-2025.3.1-aarch64.tar.gz";
-      sha256 = "fb0f81c9d2a2a604718484954b261a642be9ed6f51de98fcdc6cedb32b0a4c9e";
+      hash = "sha256-+w+BydKipgRxhISVSyYaZCvp7W9R3pj83GztsysKTJ4=";
     };
     x86_64-darwin = {
       url = "https://download.jetbrains.com/rustrover/RustRover-2025.3.1.dmg";
-      sha256 = "3899875452a5182db93b132c00dbc84394ffb637430b97f2390be8abb0412537";
+      hash = "sha256-OJmHVFKlGC25OxMsANvIQ5T/tjdDC5fyOQvoq7BBJTc=";
     };
     aarch64-darwin = {
       url = "https://download.jetbrains.com/rustrover/RustRover-2025.3.1-aarch64.dmg";
-      sha256 = "103a12ed1c37b6b38cff5d637e7dc7b8dcc78f5c576ba38b8f862c6ba3647d52";
+      hash = "sha256-EDoS7Rw3trOM/11jfn3HuNzHj1xXa6OLj4Ysa6NkfVI=";
     };
   };
+  # update-script-end: urls
 in
 (mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -42,8 +44,10 @@ in
   wmClass = "jetbrains-rustrover";
   product = "RustRover";
 
+  # update-script-start: version
   version = "2025.3.1";
   buildNumber = "253.29346.139";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/webstorm.nix b/pkgs/applications/editors/jetbrains/ides/webstorm.nix
index 34642ff373a0..18a8004da535 100644
--- a/pkgs/applications/editors/jetbrains/ides/webstorm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/webstorm.nix
@@ -9,24 +9,26 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/webstorm/WebStorm-2025.3.1.tar.gz";
-      sha256 = "08a851d216b741c49ebb6846e178fb823d329fe7b9824a2134b68c8fd25ba2ae";
+      hash = "sha256-CKhR0ha3QcSeu2hG4Xj7gj0yn+e5gkohNLaMj9Jboq4=";
     };
     aarch64-linux = {
       url = "https://download.jetbrains.com/webstorm/WebStorm-2025.3.1-aarch64.tar.gz";
-      sha256 = "fd8bb3ee70c549165d9102437bca03e857fc147281c1d7382249d4690c31dd87";
+      hash = "sha256-/Yuz7nDFSRZdkQJDe8oD6Ff8FHKBwdc4IknUaQwx3Yc=";
     };
     x86_64-darwin = {
       url = "https://download.jetbrains.com/webstorm/WebStorm-2025.3.1.dmg";
-      sha256 = "a6cb906562f95b37e9c1e34c9bd9561dea653a726c95d02bfa957acbe909b88d";
+      hash = "sha256-psuQZWL5WzfpweNMm9lWHeplOnJsldAr+pV6y+kJuI0=";
     };
     aarch64-darwin = {
       url = "https://download.jetbrains.com/webstorm/WebStorm-2025.3.1-aarch64.dmg";
-      sha256 = "1c21990cee2bbbffdd8f6c90e8071bc03ec7fe5a3662e51931c15222d4b7ccb2";
+      hash = "sha256-HCGZDO4ru//dj2yQ6AcbwD7H/lo2YuUZMcFSItS3zLI=";
     };
   };
+  # update-script-end: urls
 in
 mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -36,8 +38,10 @@ mkJetBrainsProduct {
   wmClass = "jetbrains-webstorm";
   product = "WebStorm";
 
+  # update-script-start: version
   version = "2025.3.1";
   buildNumber = "253.29346.143";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/ides/writerside.nix b/pkgs/applications/editors/jetbrains/ides/writerside.nix
index 5c48c64da658..141b994b5ea5 100644
--- a/pkgs/applications/editors/jetbrains/ides/writerside.nix
+++ b/pkgs/applications/editors/jetbrains/ides/writerside.nix
@@ -10,6 +10,7 @@
 }:
 let
   system = stdenv.hostPlatform.system;
+  # update-script-start: urls
   urls = {
     x86_64-linux = {
       url = "https://download.jetbrains.com/writerside/writerside-243.22562.371.tar.gz";
@@ -28,6 +29,7 @@ let
       sha256 = "9d86ef50b4c6d2a07d236219e9b05c0557241fb017d52ac395719bdb425130f5";
     };
   };
+  # update-script-end: urls
 in
 mkJetBrainsProduct {
   inherit libdbm fsnotifier;
@@ -37,8 +39,10 @@ mkJetBrainsProduct {
   wmClass = "jetbrains-writerside";
   product = "Writerside";
 
+  # update-script-start: version
   version = "2024.3 EAP";
   buildNumber = "243.22562.371";
+  # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
 
diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
index 43744856818e..53773104adff 100644
--- a/pkgs/applications/editors/jetbrains/readme.md
+++ b/pkgs/applications/editors/jetbrains/readme.md
@@ -1,4 +1,4 @@
-This directory contains the build expressions needed to build any of the jetbrains IDEs.
+This directory contains the build expressions needed to build any of the JetBrains IDEs.
 The jdk is in `pkgs/development/compilers/jetbrains-jdk`.
 
 ## Tests:
@@ -35,31 +35,30 @@ fetchurl {
 }
 ```
 
-## How to update stuff:
- - Run ./bin/update_bin.py, this will update binary IDEs, and automatically commit them
- - Source builds need a bit more effort, as they **aren't automated at the moment**:
-   - Run ./source/update.py ./source/sources.json. This will update the source version to the latest available version.
-   - Run these commands respectively:
-     - `nix build .#jetbrains.idea-oss.src.src && ./source/build_maven.py source/idea_maven_artefacts.json result/` for IDEA
-     - `nix build .#jetbrains.pycharm-oss.src.src && ./source/build_maven.py source/pycharm_maven_artefacts.json result/` for PyCharm
-   - Make sure the Kotlin version used is correct.
-     - Check the recommended Kotlin version in `.idea/kotlinc.xml` in the IDEA source root
-   - Do a test build
-   - If it succeeds, make a commit
-   - make a PR/merge
-   - If it fails, ping/message GenericNerdyUsername or the nixpkgs Jetbrains maintainer team
+## How to update IDEs:
+ - Run `./updater/main.py`.
+   This will update binary and source IDEs.
+   After this you can commit them.
+   - See `./updater/main.py --help` for additional flags.
+   - The IDEs have `passthru.updateScript` set up to run `./updater/main.py`.
+     The script then uses the `UPDATE_NIX_*` environment variables as documented.
+
+To keep things simple, the update script will search for the following markers and may replace any content between them:
+- `update-script-start: urls` / `update-script-end: urls`: URLs for binary IDEs
+- `update-script-start: version` / `update-script-end: version`: Version and build number for binary IDEs
+- `update-script-start: source-args` / `update-script-end: source-args`: Arguments for `mkJetBrainsSource` for source IDEs.
+
+Any comments or other manual changes between these markers will be removed when the script runs.
 
 ## How to add an IDE:
- - Make dummy entries in `bin/versions.json` (make sure to set the version to something older than the real one)
- - Run `bin/update_bin.py`
- - Add an entry in `ides.json`
- - Add an entry in `default.nix`
+ - Add a new derivation in `ides/`
+ - Add an entry to the URL templates in `updater/updateInfo.json`
+ - Add it to `default.nix`
 
 ### TODO:
  - replace `libxcrypt-legacy` with `libxcrypt` when supported
  - make `jetbrains-remote-dev.patch` cleaner
  - is extraLdPath needed for IDEA?
- - set meta.sourceProvenance for everything
  - from source builds:
    - remove timestamps in output `.jar` of `jps-bootstrap`
    - automated update scripts
diff --git a/pkgs/applications/editors/jetbrains/source/build_maven.py b/pkgs/applications/editors/jetbrains/source/build_maven.py
deleted file mode 100755
index d549072cf489..000000000000
--- a/pkgs/applications/editors/jetbrains/source/build_maven.py
+++ /dev/null
@@ -1,109 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 python3.pkgs.xmltodict
-import os
-import urllib
-from argparse import ArgumentParser
-from xmltodict import parse
-from json import dump
-from sys import stdout
-
-def get_args() -> (str, list[str]):
-    parser = ArgumentParser(
-        description="Given the path of a intellij source tree, make a list of urls and hashes of maven artefacts required to build"
-    )
-    parser.add_argument("out", help="File to output json to")
-    parser.add_argument("path", help="Path to the intellij-community source dir")
-    args = parser.parse_args()
-    return args.path, args.out
-
-
-def ensure_is_list(x):
-    if type(x) != list:
-        return [x]
-    return x
-
-def add_entries(sources, targets, hashes):
-    for artefact in sources:
-        target = None
-        base_jar_name = os.path.basename(urllib.parse.urlparse(artefact["@url"]).path)
-        for candidate in targets:
-            if candidate["@url"].endswith(base_jar_name + "!/"):
-                target = candidate
-                break
-        if target is None:
-            raise ValueError(f"Did not find target for source {artefact}")
-
-        url = artefact["@url"].removeprefix("file://$MAVEN_REPOSITORY$/")
-        if url == artefact["@url"]:
-            raise ValueError(f"Unexpected artefact URL {url}")
-
-        path = target["@url"].removeprefix("jar://$MAVEN_REPOSITORY$/").removesuffix("!/")
-        if path == target["@url"]:
-            raise ValueError(f"Unexpected target path {path}")
-
-        hashes.append({
-            "url": url,
-            "hash": artefact["sha256sum"],
-            "path": path
-        })
-
-
-def add_libraries(root_path: str, hashes: list[dict[str, str]], projects_to_process: list[str]):
-    library_paths = os.listdir(root_path + "/libraries/")
-    for path in library_paths:
-        file_contents = parse(open(root_path + "/libraries/" + path).read())
-        if "properties" not in file_contents["component"]["library"]:
-            continue
-        sources = ensure_is_list(file_contents["component"]["library"]["properties"]["verification"]["artifact"])
-        targets = ensure_is_list(file_contents["component"]["library"]["CLASSES"]["root"])
-        add_entries(sources, targets, hashes)
-
-    modules_xml = parse(open(root_path+"/modules.xml").read())
-    for module in modules_xml["project"]["component"]["modules"]["module"]:
-        projects_to_process.append(module["@filepath"])
-
-
-def add_iml(path: str, hashes: list[dict[str, str]], projects_to_process: list[str]):
-    try:
-        contents = parse(open(path).read())
-    except FileNotFoundError:
-        print(f"Warning: path {path} does not exist (did you forget the android directory?)")
-        return
-    for manager in ensure_is_list(contents["module"]["component"]):
-        if manager["@name"] != "NewModuleRootManager":
-            continue
-
-        for entry in manager["orderEntry"]:
-            if type(entry) != dict or \
-                entry["@type"] != "module-library" or \
-                "properties" not in entry["library"]:
-                continue
-
-            sources = ensure_is_list(entry["library"]["properties"]["verification"]["artifact"])
-            targets = ensure_is_list(entry["library"]["CLASSES"]["root"])
-            add_entries(sources, targets, hashes)
-
-
-def main():
-    root_path, out = get_args()
-    file_hashes = []
-    projects_to_process: list[str] = [root_path+"/.idea"]
-
-    while projects_to_process:
-        elem = projects_to_process.pop()
-        elem = elem.replace("$PROJECT_DIR$", root_path)
-        if elem.endswith(".iml"):
-            add_iml(elem, file_hashes, projects_to_process)
-        else:
-            add_libraries(elem, file_hashes, projects_to_process)
-
-    if out == "stdout":
-        dump(file_hashes, stdout, indent=4)
-    else:
-        file = open(out, "w")
-        dump(file_hashes, file, indent=4)
-        file.write("\n")
-
-
-if __name__ == '__main__':
-    main()
diff --git a/pkgs/applications/editors/jetbrains/source/update.py b/pkgs/applications/editors/jetbrains/source/update.py
deleted file mode 100755
index 967ee9f1dca8..000000000000
--- a/pkgs/applications/editors/jetbrains/source/update.py
+++ /dev/null
@@ -1,236 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 python3.pkgs.packaging python3.pkgs.xmltodict python3.pkgs.requests nurl
-import os
-import subprocess
-import pprint
-import pathlib
-import requests
-import json
-import re
-from argparse import ArgumentParser
-from xmltodict import parse
-from json import dump, loads
-from sys import stdout
-from packaging import version
-
-UPDATES_URL = "https://www.jetbrains.com/updates/updates.xml"
-IDES_FILE_PATH = pathlib.Path(__file__).parent.joinpath("..").joinpath("ides.json").resolve()
-
-
-def convert_hash_to_sri(base32: str) -> str:
-    result = subprocess.run(["nix-hash", "--to-sri", "--type", "sha256", base32], capture_output=True, check=True, text=True)
-    return result.stdout.strip()
-
-
-def ensure_is_list(x):
-    if type(x) != list:
-        return [x]
-    return x
-
-
-def one_or_more(x):
-    return x if isinstance(x, list) else [x]
-
-
-# TODO: Code duplication to update_bin.py - eventually refactor or merge scripts
-def download_channels():
-    print(f"Checking for updates from {UPDATES_URL}")
-    updates_response = requests.get(UPDATES_URL)
-    updates_response.raise_for_status()
-    root = parse(updates_response.text)
-    products = root["products"]["product"]
-    return {
-        channel["@name"]: channel
-        for product in products
-        if "channel" in product
-        for channel in one_or_more(product["channel"])
-    }
-
-
-# TODO: Code duplication to update_bin.py - eventually refactor or merge scripts
-def build_version(build):
-    build_number = build["@fullNumber"] if "@fullNumber" in build else build["@number"]
-    return version.parse(build_number)
-
-
-# TODO: Code duplication to update_bin.py - eventually refactor or merge scripts
-def latest_build(channel):
-    builds = one_or_more(channel["build"])
-    latest = max(builds, key=build_version)
-    return latest
-
-
-def jar_repositories(root_path: str) -> list[str]:
-    repositories = []
-    file_contents = parse(open(root_path + "/.idea/jarRepositories.xml").read())
-    component = file_contents['project']['component']
-    if component['@name'] != 'RemoteRepositoriesConfiguration':
-        return repositories
-    options = component['remote-repository']
-    for option in ensure_is_list(options):
-        for item in option['option']:
-            if item['@name'] == 'url':
-                repositories.append(
-                    # Remove protocol and cache-redirector server, we only want the original URL. We try both the original
-                    # URL and the URL via the cache-redirector for download in build.nix
-                    re.sub(r'^https?://', '', item['@value']).removeprefix("cache-redirector.jetbrains.com/")
-                )
-
-    return repositories
-
-
-def kotlin_jps_plugin_info(root_path: str) -> (str, str):
-    file_contents = parse(open(root_path + "/.idea/kotlinc.xml").read())
-    components = file_contents['project']['component']
-    for component in components:
-        if component['@name'] != 'KotlinJpsPluginSettings':
-            continue
-
-        option = component['option']
-        version = option['@value']
-
-        print(f"* Prefetching Kotlin JPS Plugin version {version}...")
-        prefetch = subprocess.run(["nix-prefetch-url", "--type", "sha256", f"https://packages.jetbrains.team/maven/p/ij/intellij-dependencies/org/jetbrains/kotlin/kotlin-jps-plugin-classpath/{version}/kotlin-jps-plugin-classpath-{version}.jar"], capture_output=True, check=True, text=True)
-
-        return (version, convert_hash_to_sri(prefetch.stdout.strip()))
-
-
-def requested_kotlinc_version(root_path: str) -> str:
-    file_contents = parse(open(root_path + "/.idea/kotlinc.xml").read())
-    components = file_contents['project']['component']
-    for component in components:
-        if component['@name'] != 'KotlinJpsPluginSettings':
-            continue
-
-        option = component['option']
-        version = option['@value']
-
-        return version
-
-
-def prefetch_intellij_community(variant: str, buildNumber: str) -> (str, str):
-    print("* Prefetching IntelliJ community source code...")
-    prefetch = subprocess.run(["nix-prefetch-url", "--print-path", "--unpack", "--name", "source", "--type", "sha256", f"https://github.com/jetbrains/intellij-community/archive/{variant}/{buildNumber}.tar.gz"], capture_output=True, check=True, text=True)
-    parts = prefetch.stdout.strip().split()
-
-    hash = convert_hash_to_sri(parts[0])
-    outPath = parts[1]
-
-    return (hash, outPath)
-
-
-def prefetch_android(variant: str, buildNumber: str) -> str:
-    print("* Prefetching Android plugin source code...")
-    prefetch = subprocess.run(["nix-prefetch-url", "--unpack", "--name", "source", "--type", "sha256", f"https://github.com/jetbrains/android/archive/{variant}/{buildNumber}.tar.gz"], capture_output=True, check=True, text=True)
-    return convert_hash_to_sri(prefetch.stdout.strip())
-
-
-def generate_restarter_hash(nixpkgs_path: str, root_path: str) -> str:
-    print("* Generating restarter Cargo hash...")
-    root_name = pathlib.Path(root_path).name
-    output = subprocess.run(["nurl", "--expr", f'''
-        (import {nixpkgs_path} {{}}).rustPlatform.buildRustPackage {{
-            name = "restarter";
-            src = {root_path};
-            sourceRoot = "{root_name}/native/restarter";
-            cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
-        }}
-    '''], capture_output=True, check=True, text=True)
-    return output.stdout.strip()
-
-
-def generate_jps_hash(nixpkgs_path: str, root_path: str) -> str:
-    print("* Generating jps repo hash...")
-    jps_repo_nix = pathlib.Path(__file__).parent.joinpath("jps_repo.nix").resolve()
-    output = subprocess.run(["nurl", "--expr", f'''
-        (import {nixpkgs_path} {{}}).callPackage {jps_repo_nix} {{
-            jbr = (import {nixpkgs_path} {{}}).jetbrains.jdk-no-jcef;
-            src = {root_path};
-            jpsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
-        }}
-    '''], capture_output=True, check=True, text=True)
-    return output.stdout.strip()
-
-
-def get_args() -> str:
-    parser = ArgumentParser(
-        description="Updates the IDEA / PyCharm source build infomations"
-    )
-    parser.add_argument("out", help="File to output json to")
-    args = parser.parse_args()
-    return args.out
-
-
-# TODO: Code duplication to update_bin.py - eventually refactor or merge scripts
-def get_latest_versions(channels: dict, ides: dict, name: str) -> (str, str):
-    update_channel = ides[name]['updateChannel']
-    print(f"Fetching latest {name} (channel: {update_channel}) release...")
-    channel = channels[update_channel]
-
-    build = latest_build(channel)
-    new_version = build["@version"]
-    new_build_number = ""
-    if "@fullNumber" not in build:
-        new_build_number = build["@number"]
-    else:
-        new_build_number = build["@fullNumber"]
-    version_number = new_version.split(' ')[0]
-
-    print(f"* Version: {version_number} - Build: {new_build_number}")
-    return version_number, new_build_number
-
-
-def main():
-    out = get_args()
-
-    #                                     source<jetbr.<editr.<applc.<pkgs  <nixpkgs
-    nixpkgs_path = pathlib.Path(__file__).parent.parent.parent.parent.parent.parent.resolve()
-    assert nixpkgs_path.joinpath("pkgs").is_dir(), f"nixpkgs_path ({nixpkgs_path}) doesn't seem to point to the root of the repo, please check if things were moved."
-
-    channels = download_channels()
-    with open(IDES_FILE_PATH, "r") as ides_file:
-        ides = json.load(ides_file)
-
-    idea_version, idea_build = get_latest_versions(channels, ides, 'idea-oss')
-    pycharm_version, pycharm_build = get_latest_versions(channels, ides, 'pycharm-oss')
-
-    result = { 'idea-oss': {}, 'pycharm-oss': {} }
-    result['idea-oss']['version'] = idea_version
-    result['idea-oss']['buildNumber'] = idea_build
-    result['idea-oss']['buildType'] = 'idea'
-    result['pycharm-oss']['version'] = pycharm_version
-    result['pycharm-oss']['buildNumber'] = pycharm_build
-    result['pycharm-oss']['buildType'] = 'pycharm'
-    print('Fetching IDEA info...')
-    result['idea-oss']['ideaHash'], ideaOutPath = prefetch_intellij_community('idea', result['idea-oss']['buildNumber'])
-    result['idea-oss']['androidHash'] = prefetch_android('idea', result['idea-oss']['buildNumber'])
-    result['idea-oss']['jpsHash'] = generate_jps_hash(nixpkgs_path, ideaOutPath)
-    result['idea-oss']['restarterHash'] = generate_restarter_hash(nixpkgs_path, ideaOutPath)
-    result['idea-oss']['mvnDeps'] = 'idea_maven_artefacts.json'
-    result['idea-oss']['repositories'] = jar_repositories(ideaOutPath)
-    result['idea-oss']['kotlin-jps-plugin'] = {}
-    result['idea-oss']['kotlin-jps-plugin']['version'], result['idea-oss']['kotlin-jps-plugin']['hash'] = kotlin_jps_plugin_info(ideaOutPath)
-    kotlinc_version = requested_kotlinc_version(ideaOutPath)
-    print(f"* Prefetched IDEA Open Source requested Kotlin compiler {kotlinc_version}")
-    print('Fetching PyCharm info...')
-    result['pycharm-oss']['ideaHash'], pycharmOutPath = prefetch_intellij_community('pycharm', result['pycharm-oss']['buildNumber'])
-    result['pycharm-oss']['androidHash'] = prefetch_android('pycharm', result['pycharm-oss']['buildNumber'])
-    result['pycharm-oss']['jpsHash'] = generate_jps_hash(nixpkgs_path, pycharmOutPath)
-    result['pycharm-oss']['restarterHash'] = generate_restarter_hash(nixpkgs_path, pycharmOutPath)
-    result['pycharm-oss']['mvnDeps'] = 'pycharm_maven_artefacts.json'
-    result['pycharm-oss']['repositories'] = jar_repositories(pycharmOutPath)
-    result['pycharm-oss']['kotlin-jps-plugin'] = {}
-    result['pycharm-oss']['kotlin-jps-plugin']['version'], result['pycharm-oss']['kotlin-jps-plugin']['hash'] = kotlin_jps_plugin_info(pycharmOutPath)
-    kotlinc_version = requested_kotlinc_version(pycharmOutPath)
-    print(f"* Prefetched PyCharm Open Source requested Kotlin compiler {kotlinc_version}")
-
-    if out == "stdout":
-        dump(result, stdout, indent=2)
-    else:
-        file = open(out, "w")
-        dump(result, file, indent=2)
-        file.write("\n")
-
-
-if __name__ == '__main__':
-    main()
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/__init__.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/__init__.py
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/config.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/config.py
new file mode 100644
index 000000000000..0449427e945f
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/config.py
@@ -0,0 +1,49 @@
+import os
+
+import dataclasses
+from pathlib import Path
+
+SUPPORTED_SYSTEMS = ["x86_64-linux", "aarch64-linux", "x86_64-darwin", "aarch64-darwin"]
+
+
+def find_nixpkgs(current_path: Path) -> Path:
+    if current_path.joinpath("flake.nix").exists():
+        return current_path
+    parent = current_path.parent
+    if parent == current_path:
+        raise Exception("nixpkgs could not be found, please provide --nixpkgs-root")
+    return find_nixpkgs(parent)
+
+
+@dataclasses.dataclass(slots=True)
+class UpdaterConfig:
+    nixpkgs_root: Path
+    jetbrains_root: Path
+    ide: str | None  # If None: Run for all IDEs
+    old_version: str | None
+    no_bin: bool
+    no_src: bool
+    no_maven_deps: bool
+
+    def __init__(self, argparse_result):
+        self.nixpkgs_root = (
+            Path(argparse_result.nixpkgs_root)
+            if argparse_result.nixpkgs_root is not None
+            else find_nixpkgs(Path.cwd())
+        )
+        self.jetbrains_root = (
+            self.nixpkgs_root / "pkgs" / "applications" / "editors" / "jetbrains"
+        )
+        self.ide = (
+            argparse_result.ide
+            if argparse_result.ide is not None
+            else os.environ.get("UPDATE_NIX_PNAME")
+        )
+        self.old_version = (
+            argparse_result.old_version
+            if argparse_result.old_version is not None
+            else os.environ.get("UPDATE_NIX_OLD_VERSION")
+        )
+        self.no_bin = argparse_result.no_bin
+        self.no_src = argparse_result.no_src
+        self.no_maven_deps = argparse_result.no_maven_deps
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py
new file mode 100644
index 000000000000..077bd6306e4a
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py
@@ -0,0 +1,132 @@
+import dataclasses
+from urllib import request
+from urllib.error import HTTPError
+
+import requests
+import xmltodict
+from packaging import version
+
+from jetbrains_nix_updater.config import SUPPORTED_SYSTEMS
+from jetbrains_nix_updater.ides import Ide
+from jetbrains_nix_updater.util import one_or_more
+
+UPDATES_URL = "https://www.jetbrains.com/updates/updates.xml"
+
+
+@dataclasses.dataclass(slots=True)
+class VersionInfo:
+    version: str
+    build_number: str
+    urls: dict[str, str | None]
+
+    def download_sha256(self, system: str) -> str:
+        if self.urls[system] is None:
+            raise Exception("No URL available")
+        print(f"[.] Downloading sha256 for {self.urls[system]}")
+        url = f"{self.urls[system]}.sha256"
+        download_response = requests.get(url)
+        download_response.raise_for_status()
+        return download_response.content.decode("UTF-8").split(" ")[0]
+
+
+class VersionFetcher:
+    # Cached updates.xml content
+    _channels: dict | None = None
+
+    @property
+    def channels(self) -> dict:
+        if self._channels is None:
+            self._channels = self.download_channels()
+        return self._channels
+
+    def latest_version_info(
+        self, ide: Ide, ignore_no_url_error=False
+    ) -> VersionInfo | None:
+        if ide.update_info is None:
+            print(f"[!] no update info for {ide.name} in `updateInfo.json` - skipping!")
+            return None
+        channel_name = ide.update_info["channel"]
+        channel = self.channels.get(channel_name)
+        if channel is None:
+            print(
+                f"[!] failed to find IDE channel {channel_name} - skipping! check {ide.name}'s `channel`!"
+            )
+            return None
+        try:
+            build = self.latest_build(channel)
+            new_version = build["@version"]
+            if "@fullNumber" not in build:
+                new_build_number = build["@number"]
+            else:
+                new_build_number = build["@fullNumber"]
+            if "EAP" not in channel["@name"]:
+                version_or_build_number = new_version
+            else:
+                version_or_build_number = new_build_number
+            version_number = new_version.split(" ")[0]
+            download_urls = {}
+            for system in SUPPORTED_SYSTEMS:
+                download_url = self.make_url(
+                    ide.update_info["urls"].get(system, None),
+                    version_or_build_number,
+                    version_number,
+                )
+                if not download_url and not ignore_no_url_error:
+                    print(
+                        f"[!] no valid URL found for '{ide.name}' for '{system}'! make sure `updater/updateInfo.json` contains an entry and is correct."
+                    )
+                    download_urls[system] = None
+                else:
+                    download_urls[system] = download_url
+            return VersionInfo(
+                version=new_version,
+                build_number=new_build_number,
+                urls=download_urls,
+            )
+        except Exception as e:
+            print(f"[!] exception while trying to fetch version: {e} - skipping!")
+            return None
+
+    @classmethod
+    def latest_build(cls, channel: dict) -> dict:
+        builds = one_or_more(channel["build"])
+        latest = max(builds, key=cls.build_version)
+        return latest
+
+    @staticmethod
+    def download_channels():
+        print(f"[-] Checking for updates from {UPDATES_URL}")
+        updates_response = requests.get(UPDATES_URL)
+        updates_response.raise_for_status()
+        root = xmltodict.parse(updates_response.text)
+        products = root["products"]["product"]
+        return {
+            channel["@name"]: channel
+            for product in products
+            if "channel" in product
+            for channel in one_or_more(product["channel"])
+        }
+
+    @staticmethod
+    def build_version(build):
+        build_number = (
+            build["@fullNumber"] if "@fullNumber" in build else build["@number"]
+        )
+        return version.parse(build_number)
+
+    @staticmethod
+    def make_url(
+        template: str | None, version_or_build_number: str, version_number: str
+    ) -> str | None:
+        if template is None:
+            return None
+        release = [str(n) for n in version.parse(version_number).release]
+        for k in range(len(release), 0, -1):
+            s = ".".join(release[0:k])
+            url = template.format(version=version_or_build_number, versionMajorMinor=s)
+            try:
+                if request.urlopen(url).getcode() == 200:
+                    return url
+            except HTTPError:
+                pass
+        return None
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
new file mode 100644
index 000000000000..bbe68b3a7d2f
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
@@ -0,0 +1,64 @@
+import sys
+
+from subprocess import CalledProcessError
+from typing import Iterable, TypedDict
+
+import dataclasses
+from pathlib import Path
+
+from jetbrains_nix_updater.util import run_command
+
+
+class UpdateInfo(TypedDict):
+    channel: str
+    urls: dict[str, str]
+
+
+@dataclasses.dataclass(slots=True)
+class Ide:
+    name: str
+    drv_path: Path
+    is_source: bool
+    update_info: UpdateInfo | None
+
+
+def is_source_ide(drv_path: Path):
+    assert " " not in str(drv_path)
+    try:
+        return (
+            run_command(
+                [
+                    "nix-instantiate",
+                    "--eval",
+                    "-E",
+                    f'builtins.hasAttr "mkJetBrainsSource" (builtins.functionArgs (import {drv_path}))',
+                ]
+            )
+            == "true"
+        )
+    except CalledProcessError as ex:
+        print(f"Failed to eval {drv_path}: {ex.stderr}", file=sys.stderr)
+        exit(1)
+
+
+def get_single_ide(update_info: dict[str, UpdateInfo], jb_root: Path, name: str) -> Ide:
+    drv_path = jb_root / "ides" / f"{name}.nix"
+    if not drv_path.exists():
+        raise Exception(f"IDE not found at {drv_path}")
+    return Ide(
+        name=name,
+        drv_path=drv_path,
+        is_source=is_source_ide(drv_path),
+        update_info=update_info.get(name),
+    )
+
+
+def get_all_ides(update_info: dict[str, UpdateInfo], jb_root: Path) -> Iterable[Ide]:
+    for file in sorted((jb_root / "ides").iterdir()):
+        if file.suffix == ".nix":
+            yield Ide(
+                name=file.stem,
+                drv_path=file,
+                is_source=is_source_ide(file),
+                update_info=update_info.get(file.stem),
+            )
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
new file mode 100644
index 000000000000..49095eedcaed
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
@@ -0,0 +1,37 @@
+from jetbrains_nix_updater.config import UpdaterConfig
+from jetbrains_nix_updater.fetcher import VersionInfo
+from jetbrains_nix_updater.ides import Ide
+from jetbrains_nix_updater.util import replace_blocks, convert_hash_to_sri
+
+
+def run_bin_update(ide: Ide, info: VersionInfo, config: UpdaterConfig):
+    urls_nix = ""
+    for system, url in info.urls.items():
+        urls_nix += f"""
+        {system} = {{
+          url = "{url}";
+          hash = "{convert_hash_to_sri(info.download_sha256(system))}";
+        }};"""
+
+    try:
+        replace_blocks(
+            config,
+            ide.drv_path,
+            [
+                (
+                    "version",
+                    f"""
+                        version = "{info.version}";
+                        buildNumber = "{info.build_number}";
+                    """,
+                ),
+                (
+                    "urls",
+                    f"""
+                        urls = {{{urls_nix}}};
+                    """,
+                ),
+            ],
+        )
+    except Exception as e:
+        print(f"[!] Writing update info to file failed: {e}")
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
new file mode 100644
index 000000000000..54cb9249bee4
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
@@ -0,0 +1,205 @@
+import json
+import re
+from pathlib import Path
+from xmltodict import parse
+
+from jetbrains_nix_updater.config import UpdaterConfig
+from jetbrains_nix_updater.fetcher import VersionInfo
+from jetbrains_nix_updater.ides import Ide
+from jetbrains_nix_updater.update_src_maven import (
+    get_maven_deps_for_ide,
+    ensure_is_list,
+)
+from jetbrains_nix_updater.util import replace_blocks, run_command, convert_hash_to_sri
+
+
+def jar_repositories(root_path: Path) -> list[str]:
+    repositories = []
+    file_contents = parse(open(root_path / ".idea" / "jarRepositories.xml").read())
+    component = file_contents["project"]["component"]
+    if component["@name"] != "RemoteRepositoriesConfiguration":
+        return repositories
+    options = component["remote-repository"]
+    for option in ensure_is_list(options):
+        for item in option["option"]:
+            if item["@name"] == "url":
+                repositories.append(
+                    # Remove protocol and cache-redirector server, we only want the original URL. We try both the original
+                    # URL and the URL via the cache-redirector for download in build.nix
+                    re.sub(r"^https?://", "", item["@value"]).removeprefix(
+                        "cache-redirector.jetbrains.com/"
+                    )
+                )
+
+    return repositories
+
+
+def kotlin_jps_plugin_info(root_path: Path) -> tuple[str, str]:
+    file_contents = parse(open(root_path / ".idea" / "kotlinc.xml").read())
+    components = file_contents["project"]["component"]
+    for component in components:
+        if component["@name"] != "KotlinJpsPluginSettings":
+            continue
+
+        option = component["option"]
+        version = option["@value"]
+
+        print(f"[*] Prefetching Kotlin JPS Plugin version {version}...")
+        prefetch = run_command(
+            [
+                "nix-prefetch-url",
+                "--type",
+                "sha256",
+                f"https://packages.jetbrains.team/maven/p/ij/intellij-dependencies/org/jetbrains/kotlin/kotlin-jps-plugin-classpath/{version}/kotlin-jps-plugin-classpath-{version}.jar",
+            ]
+        )
+
+        return (version, convert_hash_to_sri(prefetch))
+
+
+def requested_kotlinc_version(root_path: Path) -> str:
+    file_contents = parse(open(root_path / ".idea" / "kotlinc.xml").read())
+    components = file_contents["project"]["component"]
+    for component in components:
+        if component["@name"] != "KotlinJpsPluginSettings":
+            continue
+
+        option = component["option"]
+        version = option["@value"]
+
+        return version
+
+
+def prefetch_intellij_community(variant: str, build_number: str) -> tuple[str, Path]:
+    print("[*] Prefetching IntelliJ community source code...")
+    prefetch = run_command(
+        [
+            "nix-prefetch-url",
+            "--print-path",
+            "--unpack",
+            "--name",
+            "source",
+            "--type",
+            "sha256",
+            f"https://github.com/jetbrains/intellij-community/archive/{variant}/{build_number}.tar.gz",
+        ]
+    )
+    parts = prefetch.split()
+
+    hash = convert_hash_to_sri(parts[0])
+    out_path = parts[1]
+
+    return (hash, Path(out_path))
+
+
+def prefetch_android(variant: str, build_number: str) -> str:
+    print("[*] Prefetching Android plugin source code...")
+    prefetch = run_command(
+        [
+            "nix-prefetch-url",
+            "--unpack",
+            "--name",
+            "source",
+            "--type",
+            "sha256",
+            f"https://github.com/jetbrains/android/archive/{variant}/{build_number}.tar.gz",
+        ]
+    )
+    return convert_hash_to_sri(prefetch)
+
+
+def generate_restarter_hash(config: UpdaterConfig, root_path: Path) -> str:
+    print("[*] Generating restarter Cargo hash...")
+    root_name = root_path.name
+    return run_command(
+        [
+            "nurl",
+            "--expr",
+            f'''
+        (import {config.nixpkgs_root} {{}}).rustPlatform.buildRustPackage {{
+            name = "restarter";
+            src = {root_path};
+            sourceRoot = "{root_name}/native/restarter";
+            cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+        }}
+    ''',
+        ]
+    )
+
+
+def generate_jps_hash(config: UpdaterConfig, root_path: Path) -> str:
+    print("[*] Generating jps repo hash...")
+    jps_repo_nix = config.jetbrains_root / "source" / "jps_repo.nix"
+    return run_command(
+        [
+            "nurl",
+            "--expr",
+            f"""
+        (import {config.nixpkgs_root} {{}}).callPackage {jps_repo_nix} {{
+            jbr = (import {config.nixpkgs_root} {{}}).jetbrains.jdk-no-jcef;
+            src = {root_path};
+            jpsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+        }}
+    """,
+        ]
+    )
+
+
+def maven_out_path(jb_root: Path, name: str) -> Path:
+    return jb_root / "source" / f"{name}_maven_artefacts.json"
+
+
+def run_src_update(ide: Ide, info: VersionInfo, config: UpdaterConfig):
+    variant = ide.name.removesuffix("-oss")
+    intellij_hash, intellij_outpath = prefetch_intellij_community(
+        variant, info.build_number
+    )
+    android_hash = prefetch_android(variant, info.build_number)
+    jps_hash = generate_jps_hash(config, intellij_outpath)
+    restarter_hash = generate_restarter_hash(config, intellij_outpath)
+    repositories = jar_repositories(intellij_outpath)
+    kjps_plugin_version, kjps_plugin_hash = kotlin_jps_plugin_info(intellij_outpath)
+    kotlinc_version = requested_kotlinc_version(intellij_outpath)
+    print(
+        f"[i] Prefetched IDEA Open Source requested Kotlin compiler {kotlinc_version}"
+    )
+
+    repositories_nix = " ".join(f'"{x}"' for x in repositories)
+
+    try:
+        replace_blocks(
+            config,
+            ide.drv_path,
+            [
+                (
+                    "source-args",
+                    f"""
+                        version = "{info.version}";
+                        buildNumber = "{info.build_number}";
+                        buildType = "{variant}";
+                        ideaHash = "{intellij_hash}";
+                        androidHash = "{android_hash}";
+                        jpsHash = "{jps_hash}";
+                        restarterHash = "{restarter_hash}";
+                        mvnDeps = ../source/{variant}_maven_artefacts.json;
+                        repositories = [
+                            {repositories_nix}
+                        ];
+                        kotlin-jps-plugin = {{
+                            version = "{kjps_plugin_version}";
+                            hash = "{kjps_plugin_hash}";
+                        }};
+                    """,
+                )
+            ],
+        )
+    except Exception as e:
+        print(f"[!] Writing update info to file failed: {e}")
+        return
+
+    if not config.no_maven_deps:
+        print("[*] Collecting maven hashes")
+        maven_hashes = get_maven_deps_for_ide(config, ide)
+        with open(maven_out_path(config.jetbrains_root, variant), "w") as f:
+            json.dump(maven_hashes, f, indent=4)
+            f.write("\n")
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py
new file mode 100644
index 000000000000..7082cb783cc5
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py
@@ -0,0 +1,111 @@
+import os
+from pathlib import Path
+from tempfile import TemporaryDirectory
+from urllib.parse import urlparse
+from xmltodict import parse
+
+from jetbrains_nix_updater.config import UpdaterConfig
+from jetbrains_nix_updater.ides import Ide
+from jetbrains_nix_updater.util import ensure_is_list, run_command
+
+
+def add_entries(sources, targets, hashes):
+    for artefact in sources:
+        target = None
+        base_jar_name = os.path.basename(urlparse(artefact["@url"]).path)
+        for candidate in targets:
+            if candidate["@url"].endswith(base_jar_name + "!/"):
+                target = candidate
+                break
+        if target is None:
+            raise ValueError(f"Did not find target for source {artefact}")
+
+        url = artefact["@url"].removeprefix("file://$MAVEN_REPOSITORY$/")
+        if url == artefact["@url"]:
+            raise ValueError(f"Unexpected artefact URL {url}")
+
+        path = (
+            target["@url"].removeprefix("jar://$MAVEN_REPOSITORY$/").removesuffix("!/")
+        )
+        if path == target["@url"]:
+            raise ValueError(f"Unexpected target path {path}")
+
+        hashes.append({"url": url, "hash": artefact["sha256sum"], "path": path})
+
+
+def add_libraries(
+    root_path: str, hashes: list[dict[str, str]], projects_to_process: list[str]
+):
+    library_paths = os.listdir(root_path + "/libraries/")
+    for path in library_paths:
+        file_contents = parse(open(root_path + "/libraries/" + path).read())
+        if "properties" not in file_contents["component"]["library"]:
+            continue
+        sources = ensure_is_list(
+            file_contents["component"]["library"]["properties"]["verification"][
+                "artifact"
+            ]
+        )
+        targets = ensure_is_list(
+            file_contents["component"]["library"]["CLASSES"]["root"]
+        )
+        add_entries(sources, targets, hashes)
+
+    modules_xml = parse(open(root_path + "/modules.xml").read())
+    for module in modules_xml["project"]["component"]["modules"]["module"]:
+        projects_to_process.append(module["@filepath"])
+
+
+def add_iml(path: str, hashes: list[dict[str, str]], projects_to_process: list[str]):
+    try:
+        contents = parse(open(path).read())
+    except FileNotFoundError:
+        print(
+            f"Warning: path {path} does not exist (did you forget the android directory?)"
+        )
+        return
+    for manager in ensure_is_list(contents["module"]["component"]):
+        if manager["@name"] != "NewModuleRootManager":
+            continue
+
+        for entry in manager["orderEntry"]:
+            if (
+                type(entry) != dict
+                or entry["@type"] != "module-library"
+                or "properties" not in entry["library"]
+            ):
+                continue
+
+            sources = ensure_is_list(
+                entry["library"]["properties"]["verification"]["artifact"]
+            )
+            targets = ensure_is_list(entry["library"]["CLASSES"]["root"])
+            add_entries(sources, targets, hashes)
+
+
+def get_maven_deps_for_ide(config: UpdaterConfig, ide: Ide) -> list[dict]:
+    with TemporaryDirectory() as tmp_dir:
+        root_path = Path(tmp_dir) / "result"
+        run_command(
+            [
+                "nix-build",
+                "--out-link",
+                root_path,
+                "--attr",
+                f"jetbrains.{ide.name}.src.src",
+            ],
+            cwd=config.nixpkgs_root,
+        )
+
+        file_hashes = []
+        projects_to_process: list[str] = [str(root_path / ".idea")]
+
+        while projects_to_process:
+            elem = projects_to_process.pop()
+            elem = elem.replace("$PROJECT_DIR$", str(root_path))
+            if elem.endswith(".iml"):
+                add_iml(elem, file_hashes, projects_to_process)
+            else:
+                add_libraries(elem, file_hashes, projects_to_process)
+
+        return file_hashes
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
new file mode 100644
index 000000000000..69a23a5a7263
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
@@ -0,0 +1,82 @@
+from typing import Iterable
+
+import subprocess
+from pathlib import Path
+
+from jetbrains_nix_updater.config import UpdaterConfig
+
+
+def run_command(cmd: list[str], **kwargs) -> str:
+    result = subprocess.run(cmd, capture_output=True, check=True, text=True, **kwargs)
+    return result.stdout.strip()
+
+
+def convert_hash_to_sri(base32: str) -> str:
+    return run_command(["nix-hash", "--to-sri", "--type", "sha256", base32])
+
+
+def ensure_is_list(x):
+    if type(x) is not list:
+        return [x]
+    return x
+
+
+def one_or_more(x):
+    return x if isinstance(x, list) else [x]
+
+
+def replace_blocks(
+    config: UpdaterConfig, file: Path, blocks: Iterable[tuple[str, str]]
+):
+    """
+    Replace placeholder blocks in a nix file.
+
+    The blocks must be enclosed  in the `file` with lines
+    `# update-script-start: XXX` and `# update-script-end: XXX`,
+    where these lines must only contain that string and optionally any
+    number of leading and trailing whitespaces. `XXX` in this example is the
+    identifier of the block.
+
+    The lines between these markers are replaced with the content of the block.
+    The content is stripped of trailin and leading lines containing only whitespaces first.
+
+    The file is formatted with `nixfmt` after saving.
+    """
+    with open(file, "r") as f:
+        lines = f.readlines()
+
+    for name, block in blocks:
+        old_lines = lines
+        lines = []
+        have_found_start = False
+        have_found_end = False
+        for line in old_lines:
+            if not have_found_start and line.lstrip().startswith(
+                f"# update-script-start: {name}"
+            ):
+                have_found_start = True
+                lines.append(line)
+            elif have_found_start and line.lstrip().startswith(
+                f"# update-script-end: {name}"
+            ):
+                for replacement_line in block.splitlines(True):
+                    if replacement_line.rstrip("\n") == "":
+                        # Skip empty lines in replacement
+                        continue
+                    lines.append(replacement_line)
+                have_found_end = True
+                lines.append(line)
+            elif not have_found_start or have_found_end:
+                lines.append(line)
+        if not have_found_start or not have_found_end:
+            raise Exception(
+                f"Either start or end marker for `{name}` block missing in `{file}`"
+            )
+
+    with open(file, "w") as f:
+        f.writelines(lines)
+
+    run_command(
+        ["nix-shell", "--run", f"treefmt --no-cache {file.absolute()}"],
+        cwd=config.nixpkgs_root,
+    )
diff --git a/pkgs/applications/editors/jetbrains/updater/main.py b/pkgs/applications/editors/jetbrains/updater/main.py
new file mode 100755
index 000000000000..08e62cc17695
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/updater/main.py
@@ -0,0 +1,82 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p python3 python3.pkgs.packaging python3.pkgs.xmltodict python3.pkgs.requests nurl
+import argparse
+import json
+
+from jetbrains_nix_updater.config import UpdaterConfig
+from jetbrains_nix_updater.fetcher import VersionFetcher
+from jetbrains_nix_updater.ides import get_single_ide, get_all_ides
+from jetbrains_nix_updater.update_bin import run_bin_update
+from jetbrains_nix_updater.update_src import run_src_update
+
+
+def main():
+    parser = argparse.ArgumentParser()
+    parser.add_argument(
+        "ide",
+        nargs="?",
+        help="pname of the IDE to update. If not set, uses UPDATE_NIX_PNAME. "
+        "If that is also not set, all IDEs are updated",
+    )
+    parser.add_argument(
+        "--nixpkgs-root", help="root directory of nixpkgs, auto-detected if not given"
+    )
+    parser.add_argument(
+        "--no-bin", action="store_true", help="do not update binary IDEs"
+    )
+    parser.add_argument(
+        "--no-src", action="store_true", help="do not update source IDEs"
+    )
+    parser.add_argument(
+        "--no-maven-deps",
+        action="store_true",
+        help="do not update maven dependencies for source IDEs",
+    )
+    parser.add_argument(
+        "--old-version",
+        type=str,
+        help="old version of the IDE, only used if `ide` (or UPDATE_NIX_PNAME) is also used. "
+        "Defaults to UPDATE_NIX_OLD_VERSION. If the new version matches the old version, "
+        "exits early without making changes.",
+    )
+
+    config = UpdaterConfig(parser.parse_args())
+    print(f"[i] running jetbrains updater with: {config}")
+
+    with open(config.jetbrains_root / "updater" / "updateInfo.json", "r") as f:
+        update_info = json.load(f)
+    version_fetcher = VersionFetcher()
+
+    ides_to_run_for = (
+        [get_single_ide(update_info, config.jetbrains_root, config.ide)]
+        if config.ide is not None
+        else list(get_all_ides(update_info, config.jetbrains_root))
+    )
+
+    print(f"[.] found IDEs to update: {', '.join(ide.name for ide in ides_to_run_for)}")
+    for ide in ides_to_run_for:
+        if ide.is_source and config.no_src:
+            print(f"[!] skipping {ide.name}, due to --no-src")
+            continue
+        if not ide.is_source and config.no_bin:
+            print(f"[!] skipping {ide.name}, due to --no-bin")
+            continue
+
+        print(f"[@] updating IDE {ide.name}")
+
+        info = version_fetcher.latest_version_info(
+            ide, ignore_no_url_error=ide.is_source
+        )
+        if info is not None:
+            if config.old_version == info.version:
+                print("[o] Version is the same, no update required")
+                return
+
+            if ide.is_source:
+                run_src_update(ide, info, config)
+            else:
+                run_bin_update(ide, info, config)
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/applications/editors/jetbrains/updater/updateInfo.json b/pkgs/applications/editors/jetbrains/updater/updateInfo.json
new file mode 100644
index 000000000000..6c95f480814f
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/updater/updateInfo.json
@@ -0,0 +1,127 @@
+{
+  "clion": {
+    "channel": "CLion RELEASE",
+    "urls": {
+      "x86_64-linux": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
+      "aarch64-linux": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
+      "x86_64-darwin": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
+      "aarch64-darwin": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg"
+    }
+  },
+  "datagrip": {
+    "channel": "DataGrip RELEASE",
+    "urls": {
+      "x86_64-linux": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
+      "aarch64-linux": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
+      "x86_64-darwin": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
+      "aarch64-darwin": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg"
+    }
+  },
+  "dataspell": {
+    "channel": "DataSpell RELEASE",
+    "urls": {
+      "x86_64-linux": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
+      "aarch64-linux": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
+      "x86_64-darwin": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
+      "aarch64-darwin": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg"
+    }
+  },
+  "gateway": {
+    "channel": "Gateway RELEASE",
+    "urls": {
+      "x86_64-linux": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
+      "aarch64-linux": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.tar.gz",
+      "x86_64-darwin": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
+      "aarch64-darwin": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg"
+    }
+  },
+  "goland": {
+    "channel": "GoLand RELEASE",
+    "urls": {
+      "x86_64-linux": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
+      "aarch64-linux": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
+      "x86_64-darwin": "https://download.jetbrains.com/go/goland-{version}.dmg",
+      "aarch64-darwin": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg"
+    }
+  },
+  "idea": {
+    "channel": "IntelliJ IDEA RELEASE",
+    "urls": {
+      "x86_64-linux": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
+      "aarch64-linux": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
+      "x86_64-darwin": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
+      "aarch64-darwin": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg"
+    }
+  },
+  "idea-oss": {
+    "channel": "IntelliJ IDEA RELEASE",
+    "urls": {}
+  },
+  "mps": {
+    "channel": "MPS RELEASE",
+    "urls": {
+      "x86_64-linux": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
+      "aarch64-linux": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
+      "x86_64-darwin": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos.dmg",
+      "aarch64-darwin": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos-aarch64.dmg"
+    }
+  },
+  "phpstorm": {
+    "channel": "PhpStorm RELEASE",
+    "urls": {
+      "x86_64-linux": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
+      "aarch64-linux": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
+      "x86_64-darwin": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
+      "aarch64-darwin": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg"
+    }
+  },
+  "pycharm": {
+    "channel": "PyCharm RELEASE",
+    "urls": {
+      "x86_64-linux": "https://download.jetbrains.com/python/pycharm-{version}.tar.gz",
+      "aarch64-linux": "https://download.jetbrains.com/python/pycharm-{version}-aarch64.tar.gz",
+      "x86_64-darwin": "https://download.jetbrains.com/python/pycharm-{version}.dmg",
+      "aarch64-darwin": "https://download.jetbrains.com/python/pycharm-{version}-aarch64.dmg"
+    }
+  },
+  "pycharm-oss": {
+    "channel": "PyCharm RELEASE",
+    "urls": {}
+  },
+  "rider": {
+    "channel": "Rider RELEASE",
+    "urls": {
+      "x86_64-linux": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
+      "aarch64-linux": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
+      "x86_64-darwin": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
+      "aarch64-darwin": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg"
+    }
+  },
+  "ruby-mine": {
+    "channel": "RubyMine RELEASE",
+    "urls": {
+      "x86_64-linux": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
+      "aarch64-linux": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
+      "x86_64-darwin": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
+      "aarch64-darwin": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg"
+    }
+  },
+  "rust-rover": {
+    "channel": "RustRover RELEASE",
+    "urls": {
+      "x86_64-linux": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
+      "aarch64-linux": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
+      "x86_64-darwin": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
+      "aarch64-darwin": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg"
+    }
+  },
+  "webstorm": {
+    "channel": "WebStorm RELEASE",
+    "urls": {
+      "x86_64-linux": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
+      "aarch64-linux": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
+      "x86_64-darwin": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
+      "aarch64-darwin": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg"
+    }
+  }
+}
