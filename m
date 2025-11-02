From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] astroid: Switch to girepository-2.0
Date: Sun, 02 Nov 2025 20:05:51 +0000
Message-ID: <457894.patch.ffa116627f1f@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/ffa116627f1f6c3340ad754158dd1d38ff2c75da
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.gnome.org/GNOME/libpeas/-/issues/58.
---
 pkgs/applications/networking/mailreaders/astroid/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/astroid/default.nix b/pkgs/applications/networking/mailreaders/astroid/default.nix
index 796742c045af..ce71099f1391 100644
--- a/pkgs/applications/networking/mailreaders/astroid/default.nix
+++ b/pkgs/applications/networking/mailreaders/astroid/default.nix
@@ -41,6 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     sed -i "s~gvim ~${vim}/bin/vim -g ~g" src/config.cc
     sed -i "s~ -geom 10x10~~g" src/config.cc
+
+    # Switch to girepository-2.0
+    substituteInPlace src/plugin/gir_main.c \
+      --replace-fail "<girepository.h>" "<girepository/girepository.h>" \
+      --replace-fail "g_irepository_get_option_group" "gi_repository_get_option_group"
   '';
 
   nativeBuildInputs = [
