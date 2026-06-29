From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] music-assistant: skip failing tests on aarch64-linux
Date: Mon, 29 Jun 2026 15:28:22 +0000
Message-ID: <536703.patch.84c0cfaf3aa4@nixpkgs.nixlore.dev>
In-Reply-To: <536703@nixpkgs.nixlore.dev>
References: <536703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536703/commits/84c0cfaf3aa429419efc54c85257e9f114fc5a74
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 210abcf0c6d7..dc59bf61ada4 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -238,6 +238,14 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "tests/providers/airplay/test_player.py::test_start_pairing__pin_decision"
   ];
 
+  disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # RuntimeError: failed to initialize QNNPACK
+    "test_beat_detection"
+    "test_extended_analysis_fields"
+    "test_finalize_returns_audio_analysis_data"
+    "test_finalize_returns_none_on_early_exit"
+  ];
+
   pythonImportsCheck = [ "music_assistant" ];
 
   passthru = {
