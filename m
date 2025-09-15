From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pipewire: remove installed-test that runs forever
Date: Mon, 15 Sep 2025 10:58:03 +0000
Message-ID: <443124.patch.d444b5a0ae81@nixpkgs.nixlore.dev>
In-Reply-To: <443124@nixpkgs.nixlore.dev>
References: <443124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443124/commits/d444b5a0ae8129716f6f117d9102089345f5bc62
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pipewire installed-test alwasy files with a timeout because the
pipewire-alsa-stress runs a infinite loop.
This patch removes the test.
---
 pkgs/development/libraries/pipewire/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index a6ad948acb57..ae018111a2c3 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -244,6 +244,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs doc/*.py
     patchShebangs doc/input-filter-h.sh
+
+    # Remove installed-test that runs forever
+    sed -i -e "/test-pipewire-alsa-stress/d" pipewire-alsa/tests/meson.build
   '';
 
   postInstall = ''
