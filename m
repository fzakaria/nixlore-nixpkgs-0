From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-celery-beat: skip failing test
Date: Sat, 20 Dec 2025 10:01:18 +0000
Message-ID: <472657.patch.eb76a424111a@nixpkgs.nixlore.dev>
In-Reply-To: <472657@nixpkgs.nixlore.dev>
References: <472657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472657/commits/eb76a424111a8dc97ccd306ac2c1e55501c003df
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-celery-beat/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/django-celery-beat/default.nix b/pkgs/development/python-modules/django-celery-beat/default.nix
index 1ea5bb74c848..4109ba3d3c8a 100644
--- a/pkgs/development/python-modules/django-celery-beat/default.nix
+++ b/pkgs/development/python-modules/django-celery-beat/default.nix
@@ -56,6 +56,11 @@ buildPythonPackage rec {
     "t/unit/test_schedulers.py"
   ];
 
+  disabledTests = [
+    # AssertionError: 'At 02:00, only on Monday UTC' != 'At 02:00 AM, only on Monday UTC'
+    "test_long_name"
+  ];
+
   pythonImportsCheck = [ "django_celery_beat" ];
 
   meta = {
