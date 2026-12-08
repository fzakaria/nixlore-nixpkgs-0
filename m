From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.optedr: fix build
Date: Tue, 08 Dec 2026 09:40:30 +0000
Message-ID: <599139.patch.936c696ec20b@nixpkgs.nixlore.dev>
In-Reply-To: <599139@nixpkgs.nixlore.dev>
References: <599139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599139/commits/936c696ec20b17bf77fadc39853b022de490a126
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..e2889baf4dec 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -910,6 +910,7 @@ let
       which
     ];
     openssl = [ pkgs.pkg-config ];
+    optedr = [ pkgs.glibcLocales ];
     orbweaver = with pkgs; [
       cargo
       rustc
@@ -2901,6 +2902,12 @@ let
       '';
     });
 
+    optedr = old.optedr.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        LC_ALL = "en_US.UTF-8";
+      };
+    });
+
     pak = old.pak.overrideAttrs (attrs: {
       preConfigure = ''
         patchShebangs src/library/*/configure
