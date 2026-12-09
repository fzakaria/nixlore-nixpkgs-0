From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asteroid-filterbanks: skip failing tests
Date: Wed, 09 Dec 2026 20:33:14 +0000
Message-ID: <600009.patch.689ae524c336@nixpkgs.nixlore.dev>
In-Reply-To: <600009@nixpkgs.nixlore.dev>
References: <600009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600009/commits/689ae524c336413ea7c49d17fa444659981357fe
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asteroid-filterbanks/default.nix       | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/asteroid-filterbanks/default.nix b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
index 5eba6e0d1c42..69e6accd3884 100644
--- a/pkgs/development/python-modules/asteroid-filterbanks/default.nix
+++ b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
@@ -74,6 +74,14 @@ buildPythonPackage {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # Flaky: AssertionError: Tensor-likes are not close!
     "test_fb_def_and_forward_lowdim"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Fatal Python error: Aborted (Xbyak_aarch64::Error: label is redefined)
+    # https://github.com/uxlfoundation/oneDNN/issues/6461
+    "test_griffinlim"
+    "test_misi"
+    "test_perfect_istft_default_parameters"
+    "test_perfect_resyn_window"
   ];
 
   meta = {
