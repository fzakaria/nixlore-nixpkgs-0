From: "Bruno Rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rPackages.vapour: fix build on darwin
Date: Sun, 15 Nov 2026 12:24:47 +0000
Message-ID: <588575.patch.8d87cd2fca54@nixpkgs.nixlore.dev>
In-Reply-To: <588575@nixpkgs.nixlore.dev>
References: <588575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588575/commits/8d87cd2fca54827de9dec0ed1863d2402caf6c87
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 9a95ad11ff0a..beef94b4b87c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -3118,6 +3118,12 @@ let
       '';
     });
 
+    vapour = old.vapour.overrideAttrs (attrs: {
+      configureFlags = [
+        "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
+      ];
+    });
+
     vegan3d = old.vegan3d.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         RGL_USE_NULL = "true";
