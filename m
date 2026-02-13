From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] selfci: 0-unstable-2026-01-17 -> 0.5.0
Date: Fri, 13 Feb 2026 04:47:02 +0000
Message-ID: <490007.patch.7012c598a0be@nixpkgs.nixlore.dev>
In-Reply-To: <490007@nixpkgs.nixlore.dev>
References: <490007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490007/commits/7012c598a0be5cd16fc578e0b4dd6ae9f142f338
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/selfci/Cargo.toml.patch | 13 -------------
 pkgs/by-name/se/selfci/package.nix      | 19 ++++++++-----------
 2 files changed, 8 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/by-name/se/selfci/Cargo.toml.patch

diff --git a/pkgs/by-name/se/selfci/Cargo.toml.patch b/pkgs/by-name/se/selfci/Cargo.toml.patch
deleted file mode 100644
index ab385872ce7a..000000000000
--- a/pkgs/by-name/se/selfci/Cargo.toml.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/Cargo.toml b/Cargo.toml
-index 8f7a1e2..e2062c4 100644
---- a/Cargo.toml
-+++ b/Cargo.toml
-@@ -10,7 +10,7 @@ readme = "README.md"
- keywords = ["ci"]
- categories = ["development-tools"]
- authors = ["dpc <dpc@dpc.pw>"]
--rust-version = "1.92"
-+rust-version = "1.91"
- 
- [[bin]]
- name = "selfci"
diff --git a/pkgs/by-name/se/selfci/package.nix b/pkgs/by-name/se/selfci/package.nix
index 05a17777fded..2ebeebb79f19 100644
--- a/pkgs/by-name/se/selfci/package.nix
+++ b/pkgs/by-name/se/selfci/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchgit,
+  fetchFromRadicle,
   nix-update-script,
   rustPlatform,
   git,
@@ -9,24 +9,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "selfci";
-  version = "0-unstable-2026-01-17";
+  version = "0.5.0";
 
-  src = fetchgit {
-    url = "https://radicle.dpc.pw/z2tDzYbAXxTQEKTGFVwiJPajkbeDU.git";
-    rev = "83e693dada851ce0da32713869d3da02c52ed257";
-    hash = "sha256-f0BfHvIQnhhiPie3a+9MeEGzZ+/KcgrbKBneu8Jo+xs=";
+  src = fetchFromRadicle {
+    seed = "radicle.dpc.pw";
+    repo = "z2tDzYbAXxTQEKTGFVwiJPajkbeDU";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6Q9Enq02uJbcpr7pohh+uiGNus++TkUxCvO4KwX8fkk=";
   };
 
-  cargoHash = "sha256-Z3f35HIZiNeKeDNFPUVkFvL2OpMWzqRvxOL5/hUEzJw=";
+  cargoHash = "sha256-zgDbf0po0YJCRo4GyVce2YSzoFjBTWsKX86/aH3uZlY=";
 
   nativeBuildInputs = [
     makeWrapper
   ];
 
-  patches = [
-    ./Cargo.toml.patch
-  ];
-
   doCheck = false;
 
   postInstall = ''
