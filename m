From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uiua-unstable: 0.18.1 -> 0.19.0-dev.4
Date: Thu, 21 May 2026 12:08:31 +0000
Message-ID: <522632.patch.edbcbb74270c@nixpkgs.nixlore.dev>
In-Reply-To: <522632@nixpkgs.nixlore.dev>
References: <522632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522632/commits/edbcbb74270c6ddb550fb8e6cd9978b21f38f556
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added a patch to remove a network test that was added in a larger test suite
---
 pkgs/by-name/ui/uiua/0001-no-network-test.patch | 11 +++++++++++
 pkgs/by-name/ui/uiua/package.nix                |  2 +-
 pkgs/by-name/ui/uiua/stable.nix                 |  1 +
 pkgs/by-name/ui/uiua/unstable.nix               |  7 ++++---
 4 files changed, 17 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ui/uiua/0001-no-network-test.patch

diff --git a/pkgs/by-name/ui/uiua/0001-no-network-test.patch b/pkgs/by-name/ui/uiua/0001-no-network-test.patch
new file mode 100644
index 000000000000..97a2773194df
--- /dev/null
+++ b/pkgs/by-name/ui/uiua/0001-no-network-test.patch
@@ -0,0 +1,11 @@
+diff --git a/tests/module.ua b/tests/module.ua
+index 92e463a6..ff3f0489 100644
+--- a/tests/module.ua
++++ b/tests/module.ua
+@@ -89,6 +89,3 @@ B ← A
+   D‼ ← ^0^1
+ └─╴
+ ⍤⤙≍ 6 M!D‼++ 1 2 3
+-
+-~ "gh: uiua-lang/example-module subfolder" ~ Lang
+-⍤⤙≍ "Uiua" Lang
diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index 1f9730cc737f..fc8ff338207a 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -35,7 +35,7 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uiua";
-  inherit (versionInfo) version cargoHash;
+  inherit (versionInfo) version cargoHash patches;
 
   src = fetchFromGitHub {
     owner = "uiua-lang";
diff --git a/pkgs/by-name/ui/uiua/stable.nix b/pkgs/by-name/ui/uiua/stable.nix
index a3968b29eeda..abba313f3361 100644
--- a/pkgs/by-name/ui/uiua/stable.nix
+++ b/pkgs/by-name/ui/uiua/stable.nix
@@ -4,4 +4,5 @@ rec {
   hash = "sha256-HB6YjWi4DEbLTwMhqtcF0IufK8YEmE4w/7n/nsL8VEw=";
   cargoHash = "sha256-B2eDBf5ycFpXBk9XIzkltdr6eDs/CHHufHtjoOAvg2E=";
   updateScript = ./update-stable.sh;
+  patches = [ ];
 }
diff --git a/pkgs/by-name/ui/uiua/unstable.nix b/pkgs/by-name/ui/uiua/unstable.nix
index 2d471223ea82..53444c259903 100644
--- a/pkgs/by-name/ui/uiua/unstable.nix
+++ b/pkgs/by-name/ui/uiua/unstable.nix
@@ -1,7 +1,8 @@
 rec {
-  version = "0.18.1";
+  version = "0.19.0-dev.4";
   tag = version;
-  hash = "sha256-HB6YjWi4DEbLTwMhqtcF0IufK8YEmE4w/7n/nsL8VEw=";
-  cargoHash = "sha256-B2eDBf5ycFpXBk9XIzkltdr6eDs/CHHufHtjoOAvg2E=";
+  hash = "sha256-Df/d6dCYXRG8uWVTpLR3I8llS1ujT3QFnx5TCZSxf+0=";
+  cargoHash = "sha256-cXD780n7qI8baDYyOdJvFBvXV2qCTiutgLc19+ewHnk=";
   updateScript = ./update-unstable.sh;
+  patches = [ ./0001-no-network-test.patch ];
 }
