From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets: make ffmpeg overridable
Date: Tue, 02 Dec 2025 04:06:47 +0000
Message-ID: <467015.patch.91ca9f2ba488@nixpkgs.nixlore.dev>
In-Reply-To: <467015@nixpkgs.nixlore.dev>
References: <467015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467015/commits/91ca9f2ba4885b10ba2ba0e414e0739006e97d0d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beets/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beets/package.nix b/pkgs/by-name/be/beets/package.nix
index 0d8837e0c0d8..e6b2b42c61b4 100644
--- a/pkgs/by-name/be/beets/package.nix
+++ b/pkgs/by-name/be/beets/package.nix
@@ -1,5 +1,10 @@
 {
-  python3,
+  ffmpeg,
+  python3Packages,
 }:
 
-python3.pkgs.toPythonApplication python3.pkgs.beets
+python3Packages.toPythonApplication (
+  python3Packages.beets.override {
+    inherit ffmpeg;
+  }
+)
