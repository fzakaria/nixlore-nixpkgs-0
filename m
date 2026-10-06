From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyluwen: fix segfault
Date: Tue, 06 Oct 2026 17:41:35 +0000
Message-ID: <570954.patch.c14861fecc61@nixpkgs.nixlore.dev>
In-Reply-To: <570954@nixpkgs.nixlore.dev>
References: <570954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570954/commits/c14861fecc6146291e0693d3904b6159b90ccc96
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyluwen/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/pyluwen/default.nix b/pkgs/development/python-modules/pyluwen/default.nix
index 8c7598fc1435..4ba157428ecd 100644
--- a/pkgs/development/python-modules/pyluwen/default.nix
+++ b/pkgs/development/python-modules/pyluwen/default.nix
@@ -38,6 +38,15 @@ buildPythonPackage (finalAttrs: {
     sed -i '0,/version = /{s/version = "*.*.*"/version = "${finalAttrs.version}"/g}' Cargo.toml
   '';
 
+  # pyo3 0.19.2 predates CPython 3.13 the stable ABI avoids a segfault
+  # https://github.com/tenstorrent/luwen/blob/v0.10.0/bind/pyluwen/Cargo.toml#L27
+  maturinBuildFlags = [
+    "--features"
+    "abi3-py311"
+  ];
+
+  env.PYO3_USE_ABI3_FORWARD_COMPATIBILITY = "1";
+
   nativeBuildInputs = with rustPlatform; [
     cargoSetupHook
     maturinBuildHook
@@ -46,6 +55,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ maturin ];
 
+  pythonImportsCheck = [ "pyluwen" ];
+
   meta = {
     description = "Tenstorrent system interface library";
     homepage = "https://github.com/tenstorrent/luwen";
