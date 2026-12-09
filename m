From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pettingzoo: 1.27.0 -> 1.28.0
Date: Wed, 09 Dec 2026 12:30:47 +0000
Message-ID: <599806.patch.e16b6efd6a65@nixpkgs.nixlore.dev>
In-Reply-To: <599806@nixpkgs.nixlore.dev>
References: <599806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599806/commits/e16b6efd6a65aff05040c398d276fd6c1ad18703
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pettingzoo/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pettingzoo/default.nix b/pkgs/development/python-modules/pettingzoo/default.nix
index 0559a129940a..c5d2838a8c16 100644
--- a/pkgs/development/python-modules/pettingzoo/default.nix
+++ b/pkgs/development/python-modules/pettingzoo/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pettingzoo";
-  version = "1.27.0";
+  version = "1.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Farama-Foundation";
     repo = "PettingZoo";
     tag = finalAttrs.version;
-    hash = "sha256-fiaHuMmoaL6VweDcXZVLaQcvXHG3B0zcOrePlOajQzo=";
+    hash = "sha256-VwLXuZFuf5wJg7Zywa6aG6MV5yTR7iFAnPy6i3vanOg=";
   };
 
   build-system = [
@@ -120,6 +120,10 @@ buildPythonPackage (finalAttrs: {
     "test_kaz_obs_updates"
     "test_rgb_array_render_does_not_init_audio"
   ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # Asserts the x86 behavior of casting inf to int32 (INT32_MIN), whereas aarch64 saturates
+    "test_unbounded_space_cast_to_int_collapses"
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Crashes on darwin: `Fatal Python error: Aborted`
     "test_multi_episode_parallel_env_wrapper"
