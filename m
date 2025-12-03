From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets: revert "make ffmpeg overridable"
Date: Wed, 03 Dec 2025 19:35:20 +0000
Message-ID: <467573.patch.3860be353a70@nixpkgs.nixlore.dev>
In-Reply-To: <467573@nixpkgs.nixlore.dev>
References: <467573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467573/commits/3860be353a70931a64829964b48eca887b268903
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 91ca9f2ba4885b10ba2ba0e414e0739006e97d0d .
---
 pkgs/by-name/be/beets/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/be/beets/package.nix b/pkgs/by-name/be/beets/package.nix
index e6b2b42c61b4..0d8837e0c0d8 100644
--- a/pkgs/by-name/be/beets/package.nix
+++ b/pkgs/by-name/be/beets/package.nix
@@ -1,10 +1,5 @@
 {
-  ffmpeg,
-  python3Packages,
+  python3,
 }:
 
-python3Packages.toPythonApplication (
-  python3Packages.beets.override {
-    inherit ffmpeg;
-  }
-)
+python3.pkgs.toPythonApplication python3.pkgs.beets
