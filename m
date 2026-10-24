From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] canaille: fix build with wtforms 3.3.2
Date: Sat, 24 Oct 2026 18:33:54 +0000
Message-ID: <578423.patch.815a7789df52@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423/commits/815a7789df522bc33c41ff843c3f43f2b2edd85b
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.com/yaal/canaille/-/commit/0d399bb96bf3b5fdb37ade8583ac4c267b4fffc6

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/ca/canaille/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
index b1222080be3b..fc4250219579 100644
--- a/pkgs/by-name/ca/canaille/package.nix
+++ b/pkgs/by-name/ca/canaille/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   python3,
   fetchFromGitLab,
+  fetchpatch,
   cacert,
   openldap,
   nixosTests,
@@ -49,6 +50,15 @@ python.pkgs.buildPythonApplication (finalAttrs: {
 
   inherit version src;
 
+  patches = [
+    (fetchpatch {
+      name = "fix-build-with-wtforms-3-3-2.patch";
+      url = "https://gitlab.com/yaal/canaille/-/commit/0d399bb96bf3b5fdb37ade8583ac4c267b4fffc6.patch";
+      hash = "sha256-awuEd28Dd72pA0fBm1zukC8WVdb1w5RSM0oBm2umjNs=";
+      excludes = [ "CHANGES.rst" ];
+    })
+  ];
+
   postPatch = ''
     ln -s ${frontendDependencies} canaille/static/vendor
   '';
