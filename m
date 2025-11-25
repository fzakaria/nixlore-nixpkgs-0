From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.fetchtorrent: don't run these tests on Hydra
Date: Tue, 25 Nov 2025 17:35:27 +0000
Message-ID: <464999.patch.898445631d85@nixpkgs.nixlore.dev>
In-Reply-To: <464999@nixpkgs.nixlore.dev>
References: <464999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464999/commits/898445631d8546eba0939aa0e625b678a5922a05
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
