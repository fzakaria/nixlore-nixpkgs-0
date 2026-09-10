From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant: skip failing test on aarch64-linux
Date: Thu, 10 Sep 2026 06:26:38 +0000
Message-ID: <561825.patch.9d6fe22b5598@nixpkgs.nixlore.dev>
In-Reply-To: <561825@nixpkgs.nixlore.dev>
References: <561825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561825/commits/9d6fe22b559849c646cb0140b127dd6ac9fe5023
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index f588e525b18f..d0815bb8a239 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -241,6 +241,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # RuntimeError: failed to initialize QNNPACK
     "test_beat_detection"
+    "test_digital_silence_yields_finite_spectral_centroid"
     "test_extended_analysis_fields"
     "test_finalize_returns_audio_analysis_data"
     "test_finalize_returns_none_on_early_exit"
