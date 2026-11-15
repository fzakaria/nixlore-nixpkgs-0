From: "Bruno Rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rPackages.sf: fix build on darwin
Date: Sun, 15 Nov 2026 12:24:45 +0000
Message-ID: <588575.patch.77edbfd3915c@nixpkgs.nixlore.dev>
In-Reply-To: <588575@nixpkgs.nixlore.dev>
References: <588575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588575/commits/77edbfd3915ce1adaeecbf8adb14cec6926054b5
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 10c85df3c1ab..75e5e136f448 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -3019,6 +3019,12 @@ let
       '';
     });
 
+    sf = old.sf.overrideAttrs (attrs: {
+      configureFlags = [
+        "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
+      ];
+    });
+
     slfm = old.slfm.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         PKG_LIBS = "-L${pkgs.blas}/lib -lblas -L${pkgs.lapack}/lib -llapack";
