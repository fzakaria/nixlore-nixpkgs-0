From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.fetchtorrent: don't run these tests on Hydra
Date: Sun, 30 Nov 2025 15:55:30 +0000
Message-ID: <466600.patch.159fbf54e5a0@nixpkgs.nixlore.dev>
In-Reply-To: <466600@nixpkgs.nixlore.dev>
References: <466600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466600/commits/159fbf54e5a0b01ab7fe31a0f2df52238639a4de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 898445631d8546eba0939aa0e625b678a5922a05)
---
 pkgs/build-support/fetchtorrent/tests.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
index 57ad7941c8a3..3e3f6c9adfb8 100644
--- a/pkgs/build-support/fetchtorrent/tests.nix
+++ b/pkgs/build-support/fetchtorrent/tests.nix
@@ -29,6 +29,11 @@ let
     '';
     license = lib.licenses.cc-by-30;
     homepage = "https://durian.blender.org/";
+
+    # Reported in https://github.com/NixOS/nixpkgs/pull/458193#issuecomment-3575753211 that these
+    # tests are causing Hydra to spin for hours. They all pass locally, and we don't care too much
+    # about running them on Hydra.
+    hydraPlatforms = [ ];
   };
 
   # Via https://webtorrent.io/free-torrents
