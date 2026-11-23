From: "Karl Beecken" <karl@beecken.berlin>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] esphome: add sh to wrapper path
Date: Mon, 23 Nov 2026 12:18:32 +0000
Message-ID: <592099.patch.f74aead33b50@nixpkgs.nixlore.dev>
In-Reply-To: <592099@nixpkgs.nixlore.dev>
References: <592099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592099/commits/f74aead33b5047d6a45073639e2dd0fad00ea5d6
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esphome/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 20f39b421573..36f6f50a0645 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -4,6 +4,7 @@
   python3Packages,
   fetchFromGitHub,
   installShellFiles,
+  bashNonInteractive,
   platformio,
   platformio-core,
   esptool,
@@ -101,6 +102,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # platformio is used in esphome/platformio_api.py
     # esptool is used in esphome/__main__.py
     # git is used in esphome/git.py
+    # sh is used by ninja, which nixpkgs patches to look up in PATH (see https://github.com/NixOS/nixpkgs/pull/432064)
     "--prefix"
     "PATH"
     ":"
@@ -108,6 +110,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       platformio
       esptool
       git
+      bashNonInteractive
     ])
 
     # The dashboard requires esphome to be importable
