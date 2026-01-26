From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dell-530cdn: set pname and version instead of name
Date: Mon, 26 Jan 2026 22:58:54 +0000
Message-ID: <484203.patch.5dd92afb4d69@nixpkgs.nixlore.dev>
In-Reply-To: <484203@nixpkgs.nixlore.dev>
References: <484203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484203/commits/5dd92afb4d692f9eca9ba5da2c05a34e3e13418c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dell-530cdn/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/dell-530cdn/package.nix b/pkgs/by-name/de/dell-530cdn/package.nix
index 6c72c3498c98..023b4ae66b14 100644
--- a/pkgs/by-name/de/dell-530cdn/package.nix
+++ b/pkgs/by-name/de/dell-530cdn/package.nix
@@ -12,9 +12,14 @@ let
     sha256 = "0pj32sj6jcdnpa5v75af0hnvx4z0ky0m1k2522cfdx4cb1r2lna9";
   };
 in
-runCommand "Dell-5130cdn-Color-Laser-1.3-1" { } ''
-  mkdir -p usr/share/cups/model
-  ${rpm}/bin/rpm2cpio ${src} | ${cpio}/bin/cpio -i
-  mkdir -p $out/share/ppd
-  mv usr/share/cups/model/Dell $out/share/ppd
-''
+runCommand "Dell-5130cdn-Color-Laser-${version}"
+  {
+    pname = "dell-5130cdn-color-laser";
+    inherit version;
+  }
+  ''
+    mkdir -p usr/share/cups/model
+    ${rpm}/bin/rpm2cpio ${src} | ${cpio}/bin/cpio -i
+    mkdir -p $out/share/ppd
+    mv usr/share/cups/model/Dell $out/share/ppd
+  ''
