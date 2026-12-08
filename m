From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.gridmicrotex: fix build
Date: Tue, 08 Dec 2026 09:39:25 +0000
Message-ID: <599137.patch.efc088693a2a@nixpkgs.nixlore.dev>
In-Reply-To: <599137@nixpkgs.nixlore.dev>
References: <599137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599137/commits/efc088693a2a17f045fd0bafcd0074abf8a6b712
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..862c432b5b69 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1553,7 +1553,10 @@ let
     gpg = [ pkgs.gpgme ];
     gpuMagic = [ pkgs.ocl-icd ];
     gridGraphics = [ pkgs.which ];
-    gridmicrotex = [ pkgs.freetype ];
+    gridmicrotex = with pkgs; [
+      freetype
+      fribidi
+    ];
     h5vc = with pkgs; [
       zlib
       bzip2
