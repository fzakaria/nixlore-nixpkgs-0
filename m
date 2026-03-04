From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-weasyprint: disable failing test with weasyprint 68
Date: Wed, 04 Mar 2026 10:20:15 +0000
Message-ID: <496532.patch.bd17e4551c59@nixpkgs.nixlore.dev>
In-Reply-To: <496532@nixpkgs.nixlore.dev>
References: <496532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496532/commits/bd17e4551c59f8cb8d0c67b846e622d5333019e9
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_get_pdf_download_and_options tries to open /static/css/print.css
in the Nix test environment and fails with FileNotFoundError.

Disable this single upstream test so the package keeps building while
retaining the rest of the test suite.
---
 .../development/python-modules/django-weasyprint/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/django-weasyprint/default.nix b/pkgs/development/python-modules/django-weasyprint/default.nix
index 25722129896d..f496f7948286 100644
--- a/pkgs/development/python-modules/django-weasyprint/default.nix
+++ b/pkgs/development/python-modules/django-weasyprint/default.nix
@@ -33,6 +33,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # Fails with weasyprint >= 68 (tries to open /static/css/print.css in test env)
+    "test_get_pdf_download_and_options"
+  ];
+
   pythonImportsCheck = [ "django_weasyprint" ];
 
   meta = {
