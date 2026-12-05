From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pillow-jpls: fix tests with Pillow 13
Date: Sat, 05 Dec 2026 17:22:58 +0000
Message-ID: <598036.patch.a626f3c9adb7@nixpkgs.nixlore.dev>
In-Reply-To: <598036@nixpkgs.nixlore.dev>
References: <598036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598036/commits/a626f3c9adb75383f0fee828b6152311ac550a41
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit b83c07b065e4b01ab8c8bdb69a194a21b3864324)
---
 pkgs/development/python-modules/pillow-jpls/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pillow-jpls/default.nix b/pkgs/development/python-modules/pillow-jpls/default.nix
index 94d490ff54e2..bbbd10b66c1a 100644
--- a/pkgs/development/python-modules/pillow-jpls/default.nix
+++ b/pkgs/development/python-modules/pillow-jpls/default.nix
@@ -36,6 +36,11 @@ buildPythonPackage (finalAttrs: {
     substituteInPlace pyproject.toml \
       --replace-fail '"conan~=2.0.16",' "" \
       --replace-fail '"pybind11~=2.11.1",' '"pybind11",'
+
+    # Pillow 13 rejects an explicit "I;16" mode for native uint16 arrays,
+    # let Pillow infer the mode from the array in that case
+    substituteInPlace test/test_image_formats.py \
+      --replace-fail 'Image.fromarray(data, mode)' 'Image.fromarray(data, None if mode == "I;16" else mode)'
   '';
 
   build-system = [
