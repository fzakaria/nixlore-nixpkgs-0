From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mailmanPackages.hyperkitty: backport Django 5.2 compat
Date: Sat, 21 Feb 2026 15:28:24 +0000
Message-ID: <492807.patch.bbd173f6bb13@nixpkgs.nixlore.dev>
In-Reply-To: <492807@nixpkgs.nixlore.dev>
References: <492807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492807/commits/bbd173f6bb1381ac5cedc9af63f82c9a0d50123b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailman/hyperkitty.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/servers/mail/mailman/hyperkitty.nix b/pkgs/servers/mail/mailman/hyperkitty.nix
index 083e200e6505..6d2b8780f135 100644
--- a/pkgs/servers/mail/mailman/hyperkitty.nix
+++ b/pkgs/servers/mail/mailman/hyperkitty.nix
@@ -30,8 +30,19 @@ buildPythonPackage rec {
       url = "https://gitlab.com/mailman/hyperkitty/-/commit/6c3d402dc0981e545081a3baf13db7e491356e75.patch";
       hash = "sha256-ep9cFZe9/sIfIP80pLBOMYkJKWvNT7DRqg80DQSdRFw=";
     })
+    # Fix test with Django 5.2
+    (fetchpatch {
+      url = "https://gitlab.com/mailman/hyperkitty/-/commit/e815be11752ac6a3e839b155f0c43808619c56b0.patch";
+      hash = "sha256-fsJyNsh3l5iR9WgsiEsHlptkN+nlWoop0m2STyucDEc=";
+    })
   ];
 
+  prePatch = ''
+    # Upstream: https://gitlab.com/mailman/hyperkitty/-/commit/b8b7536c2cb7380ec55ed62140617cff8ae36b1d
+    substituteInPlace pyproject.toml \
+      --replace-fail '"django>=4.2,<5.1"' '"django>=4.2,<5.3"'
+  '';
+
   build-system = [
     pdm-backend
   ];
