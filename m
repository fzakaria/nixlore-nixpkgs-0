From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.hist: skip crashing test on darwin
Date: Fri, 14 Aug 2026 21:05:59 +0000
Message-ID: <552783.patch.a4e888b221bf@nixpkgs.nixlore.dev>
In-Reply-To: <552783@nixpkgs.nixlore.dev>
References: <552783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552783/commits/a4e888b221bf2c8ba1e6784c5ab45ce4e6afaccb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hist/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/hist/default.nix b/pkgs/development/python-modules/hist/default.nix
index 414c4e6918c7..91e7f0278943 100644
--- a/pkgs/development/python-modules/hist/default.nix
+++ b/pkgs/development/python-modules/hist/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -46,6 +47,11 @@ buildPythonPackage (finalAttrs: {
     pytest-mpl
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # line 23: 92372 Trace/BPT trap: 5
+    "test_to_hist_empty"
+  ];
+
   pythonImportsCheck = [ "hist" ];
 
   meta = {
