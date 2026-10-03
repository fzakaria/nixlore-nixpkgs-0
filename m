From: "Allsimon" <simon.allegraud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mitmproxy-rs: 0.12.8 -> 0.12.11
Date: Sat, 03 Oct 2026 17:06:03 +0000
Message-ID: <569896.patch.33bf7f507f36@nixpkgs.nixlore.dev>
In-Reply-To: <569896@nixpkgs.nixlore.dev>
References: <569896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569896/commits/33bf7f507f36e1d9fd0767883bac5a7dfc1d3ce3
X-GitHub-Login: Allsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mitmproxy/mitmproxy_rs/blob/v0.12.11/CHANGELOG.md#20-july-2026-mitmproxy_rs-01211
---
 pkgs/development/python-modules/mitmproxy-linux/default.nix | 4 +---
 pkgs/development/python-modules/mitmproxy-macos/default.nix | 2 +-
 pkgs/development/python-modules/mitmproxy-rs/default.nix    | 6 +++---
 3 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy-linux/default.nix b/pkgs/development/python-modules/mitmproxy-linux/default.nix
index 085f9cdbf645..9f860f1912d2 100644
--- a/pkgs/development/python-modules/mitmproxy-linux/default.nix
+++ b/pkgs/development/python-modules/mitmproxy-linux/default.nix
@@ -13,9 +13,7 @@ buildPythonPackage {
 
   postPatch = ''
     substituteInPlace ../mitmproxy-rs-*-vendor/*/aya-build-*/src/lib.rs \
-      --replace-fail '"+nightly",' "" \
-      --replace-fail '"-Z",' "" \
-      --replace-fail '"build-std=core",' ""
+      --replace-fail 'cmd.args(["-Z", "build-std=core"]);' ""
 
     substituteInPlace mitmproxy-linux-ebpf/.cargo/config.toml \
       --replace-fail 'build-std = ["core"]' ""
diff --git a/pkgs/development/python-modules/mitmproxy-macos/default.nix b/pkgs/development/python-modules/mitmproxy-macos/default.nix
index c1597ec6c2a7..a25e1aa86f23 100644
--- a/pkgs/development/python-modules/mitmproxy-macos/default.nix
+++ b/pkgs/development/python-modules/mitmproxy-macos/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     format = "wheel";
     dist = "py3";
     python = "py3";
-    hash = "sha256-baAfEY4hEN3wOEicgE53gY71IX003JYFyyZaNJ7U8UA=";
+    hash = "sha256-YzSdm0ZRTKZ5VHZR98BUj5IiiS7fvLoIe4KzJE+66Fk=";
   };
 
   # repo has no python tests
diff --git a/pkgs/development/python-modules/mitmproxy-rs/default.nix b/pkgs/development/python-modules/mitmproxy-rs/default.nix
index fc18dc650786..a21dc3b06bd4 100644
--- a/pkgs/development/python-modules/mitmproxy-rs/default.nix
+++ b/pkgs/development/python-modules/mitmproxy-rs/default.nix
@@ -11,21 +11,21 @@
 
 buildPythonPackage rec {
   pname = "mitmproxy-rs";
-  version = "0.12.8";
+  version = "0.12.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mitmproxy";
     repo = "mitmproxy_rs";
     tag = "v${version}";
-    hash = "sha256-UKvag65KP58/4lZzbwR1sM90z8TOw/0BY3NTLZ4LKxM=";
+    hash = "sha256-m4rep06gefuyTu41wT7OYALC3+ddjaXmK4i03iAxtxo=";
   };
 
   buildAndTestSubdir = "mitmproxy-rs";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-P6tVyv38hgf5mdUHdHwGwgrM1/7qf15YnhulBqsN5eg=";
+    hash = "sha256-k8yF1MlzxqbXrnYNuSAzW1q4UcN/S/hOmvKjkfzpqFg=";
   };
 
   nativeBuildInputs = [
