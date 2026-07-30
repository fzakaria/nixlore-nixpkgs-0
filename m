From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] pretalx: pin django-hierarkey at 2.0.1
Date: Thu, 30 Jul 2026 21:39:08 +0000
Message-ID: <547559.patch.4963c5561cac@nixpkgs.nixlore.dev>
In-Reply-To: <547559@nixpkgs.nixlore.dev>
References: <547559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547559/commits/4963c5561cacad806f1aa4690e569d6b2ac0516d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 2.0.1 tests fail due to unexpected increased query volume.
---
 pkgs/by-name/pr/pretalx/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 58b4c584f053..8edf195f9177 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -15,6 +15,19 @@ let
     self = python;
     packageOverrides = final: prev: {
       django = prev.django_6;
+
+      django-hierarkey = prev.django-hierarkey.overrideAttrs (oldAttrs: {
+        version = "2.0.1";
+
+        src = fetchFromGitHub {
+          owner = "raphaelm";
+          repo = "django-hierarkey";
+          tag = "2.0.1";
+          hash = "sha256-zIz7aokOGLGXV/xJnYcz8lBP7b2rxLrfaD3i/DLpFR8=";
+        };
+
+        postPatch = null;
+      });
     };
   };
 in
