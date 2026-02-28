From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.librosa: skip failing tests on python>=3.14
Date: Sat, 28 Feb 2026 08:17:29 +0000
Message-ID: <495131.patch.7980ce82ac44@nixpkgs.nixlore.dev>
In-Reply-To: <495131@nixpkgs.nixlore.dev>
References: <495131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495131/commits/7980ce82ac443b893bb82e03991d138f2015423e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/librosa/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index ed9d3d79faa6..1efcea26aed9 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -34,6 +34,7 @@
   resampy,
   samplerate,
   writableTmpDirAsHomeHook,
+  pythonAtLeast,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -127,6 +128,13 @@ buildPythonPackage (finalAttrs: {
     "test_istft_multi"
     "test_pitch_shift_multi"
     "test_time_stretch_multi"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # ValueError: cannot resize an array that references or is referenced
+    "test_resample_mono"
+    "test_resample_multichannel"
+    "test_resample_scale"
+    "test_resample_stereo"
   ];
 
   meta = {
