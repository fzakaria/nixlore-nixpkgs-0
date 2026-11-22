From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsoup_3: disable `logger-test` on 32-bit platforms
Date: Sun, 22 Nov 2026 00:18:38 +0000
Message-ID: <591529.patch.7d7d2262a05d@nixpkgs.nixlore.dev>
In-Reply-To: <591529@nixpkgs.nixlore.dev>
References: <591529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591529/commits/7d7d2262a05dca9ae6c81b73d1f33a5cd491ae42
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test allocates too much memory in one allocation for 32-bit
platforms.

Upstream issue: https://gitlab.gnome.org/GNOME/libsoup/-/work_items/556
Hydra: https://hydra.nixos.org/build/354380346
---
 pkgs/by-name/li/libsoup_3/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libsoup_3/package.nix b/pkgs/by-name/li/libsoup_3/package.nix
index ceca62cf3724..b1b357dc7f9b 100644
--- a/pkgs/by-name/li/libsoup_3/package.nix
+++ b/pkgs/by-name/li/libsoup_3/package.nix
@@ -96,6 +96,11 @@ stdenv.mkDerivation (finalAttrs: {
   disabledTests = [
     "hsts-test"
     "hsts-db-test"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.is32bit [
+    # Test allocates too much memory in one allocation for 32-bit platforms
+    # https://gitlab.gnome.org/GNOME/libsoup/-/work_items/556
+    "logger-test"
   ];
 
   separateDebugInfo = true;
