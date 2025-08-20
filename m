From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pretalx: pin django-hierarkey at 1.2.1
Date: Wed, 20 Aug 2025 20:29:15 +0000
Message-ID: <435384.patch.5e8718c39ba7@nixpkgs.nixlore.dev>
In-Reply-To: <435384@nixpkgs.nixlore.dev>
References: <435384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435384/commits/5e8718c39ba78e8baf0695bedefbd135a32e7b38
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On production installs this update requires a migration.
---
 pkgs/by-name/pr/pretalx/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 0f684765681a..7984f5da15f4 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -19,6 +19,16 @@ let
         # https://github.com/django-extensions/django-extensions/issues/1885
         doCheck = false;
       };
+
+      django-hierarkey = prev.django-hierarkey.overridePythonAttrs rec {
+        version = "1.2.1";
+        src = fetchFromGitHub {
+          owner = "raphaelm";
+          repo = "django-hierarkey";
+          tag = version;
+          hash = "sha256-GkCNVovo2bDCp6m2GBvusXsaBhcmJkPNu97OdtsYROY=";
+        };
+      };
     };
   };
 
@@ -89,7 +99,6 @@ python.pkgs.buildPythonApplication rec {
     "django-compressor"
     "django-csp"
     "django-filter"
-    "django-hierarkey"
     "django-i18nfield"
     "djangorestframework"
     "markdown"
