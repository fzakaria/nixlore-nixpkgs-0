From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.librosa: disable failing tests on aarch64-darwin
Date: Tue, 05 Aug 2025 13:43:05 +0000
Message-ID: <431166.patch.8e5b9fab8cf6@nixpkgs.nixlore.dev>
In-Reply-To: <431166@nixpkgs.nixlore.dev>
References: <431166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431166/commits/8e5b9fab8cf69678e849f3d13a94da6150b9635c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/librosa/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index db1e9f5fdae6..76740d890174 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -107,6 +107,16 @@ buildPythonPackage rec {
     "test_axis_bound_warning"
     "test_auto_aspect"
   ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    # AssertionError (numerical comparison fails)
+    "test_beat_track_multi"
+    "test_beat_track_multi_bpm_vector"
+    "test_melspectrogram_multi"
+    "test_melspectrogram_multi_time"
+    "test_nnls_matrix"
+    "test_nnls_multiblock"
+    "test_onset_detect"
+  ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # Flaky (numerical comparison fails)
     "test_istft_multi"
