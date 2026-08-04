From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] py-spy: add versionCheckHook
Date: Tue, 04 Aug 2026 23:55:06 +0000
Message-ID: <549340.patch.a722c751a90c@nixpkgs.nixlore.dev>
In-Reply-To: <549340@nixpkgs.nixlore.dev>
References: <549340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549340/commits/a722c751a90c6ef6adf5c74e367aedf277c40fb9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/py-spy/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/py/py-spy/package.nix b/pkgs/by-name/py/py-spy/package.nix
index beb8120fccf3..b49b32253836 100644
--- a/pkgs/by-name/py/py-spy/package.nix
+++ b/pkgs/by-name/py/py-spy/package.nix
@@ -10,6 +10,7 @@
 
   # tests
   python3,
+  versionCheckHook,
 }:
 
 let
@@ -56,6 +57,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_thread_names"
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = {
     description = "Sampling profiler for Python programs";
     mainProgram = "py-spy";
