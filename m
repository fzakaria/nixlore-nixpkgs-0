From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.beangulp: fix build
Date: Tue, 14 Oct 2025 11:55:30 +0000
Message-ID: <451933.patch.71eb4a123233@nixpkgs.nixlore.dev>
In-Reply-To: <451933@nixpkgs.nixlore.dev>
References: <451933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451933/commits/71eb4a12323323d858cb36df69aa9101f0efc5f2
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beangulp/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/beangulp/default.nix b/pkgs/development/python-modules/beangulp/default.nix
index 6299ca35159a..d051c0bc622b 100644
--- a/pkgs/development/python-modules/beangulp/default.nix
+++ b/pkgs/development/python-modules/beangulp/default.nix
@@ -6,6 +6,7 @@
   chardet,
   click,
   fetchFromGitHub,
+  fetchpatch2,
   lxml,
   petl,
   python-magic,
@@ -25,6 +26,13 @@ buildPythonPackage rec {
     hash = "sha256-h7xLHwEyS+tOI7v6Erp12VfVnxOf4930++zghhC3in4=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/beancount/beangulp/commit/254bfb38ffed049ef8f3041bfaf01b3f5a8aa771.patch?full_index=1";
+      hash = "sha256-ojysT23K0xmFafzTnRZiHkLS2ioDR/tVK02mfF7N9so=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
