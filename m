From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.django-bootstrap5: fix build with uv_build 0.9.0
Date: Tue, 07 Oct 2025 16:57:19 +0000
Message-ID: <449568.patch.555d58793034@nixpkgs.nixlore.dev>
In-Reply-To: <449568@nixpkgs.nixlore.dev>
References: <449568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449568/commits/555d58793034729fe2cd9aa28fdb9210f0bf8738
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-bootstrap5/default.nix       | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/django-bootstrap5/default.nix b/pkgs/development/python-modules/django-bootstrap5/default.nix
index a3a67ada4c95..9327c112676e 100644
--- a/pkgs/development/python-modules/django-bootstrap5/default.nix
+++ b/pkgs/development/python-modules/django-bootstrap5/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   django,
   fetchFromGitHub,
+  fetchpatch2,
   jinja2,
   pillow,
   pytest-django,
@@ -23,6 +24,15 @@ buildPythonPackage rec {
     hash = "sha256-aqP2IkAkZsw5vbQxhiy9L3giSgb0seub9gsxPTajiXo=";
   };
 
+  patches = [
+    # https://github.com/zostera/django-bootstrap5/pull/769
+    (fetchpatch2 {
+      name = "uv-build.patch";
+      url = "https://github.com/Prince213/django-bootstrap5/commit/e588b25e0c81d9133ca2b9391c125b41d485aefc.patch?full_index=1";
+      hash = "sha256-cFOY+pu2TAZXpAipSIQh1nPPC0ipfncvpObcH667+ac=";
+    })
+  ];
+
   build-system = [ uv-build ];
 
   dependencies = [ django ];
