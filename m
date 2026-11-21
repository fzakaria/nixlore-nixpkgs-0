From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.pytest-tap: fix pytest 9.2 compat
Date: Sat, 21 Nov 2026 22:07:52 +0000
Message-ID: <591501.patch.6be8a22284c5@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/6be8a22284c530356f70aad72f0a6ac01cc786be
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-tap/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-tap/default.nix b/pkgs/development/python-modules/pytest-tap/default.nix
index d51ff22a94a0..fd32aaa1eecd 100644
--- a/pkgs/development/python-modules/pytest-tap/default.nix
+++ b/pkgs/development/python-modules/pytest-tap/default.nix
@@ -28,6 +28,12 @@ buildPythonPackage rec {
       url = "https://github.com/python-tap/pytest-tap/commit/056a44a632b1af19d9ba4b5044768bde3dd6a764.patch";
       hash = "sha256-P52NqgXtnO2SthDwVbT+NVPeBNhjGS/8Vsbe/WLCc3A=";
     })
+    (fetchpatch {
+      name = "pytest-9.2-compat.patch";
+      url = "https://github.com/python-tap/pytest-tap/commit/b5cda048aa374c45cc29074dcd8639cf90b6c44c.patch";
+      excludes = [ "uv.lock" ];
+      hash = "sha256-hWwhvPEXAS7oUkICBG2lSm+Yfy1ADohpj6lIRjB1LGg=";
+    })
   ];
 
   build-system = [ hatchling ];
