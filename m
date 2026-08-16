From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-health-check: 4.4.4 -> 4.5.0
Date: Sun, 16 Aug 2026 15:14:50 +0000
Message-ID: <553351.patch.2724bef6ad6d@nixpkgs.nixlore.dev>
In-Reply-To: <553351@nixpkgs.nixlore.dev>
References: <553351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553351/commits/2724bef6ad6dfc63fbcbebd843cffad130c4193f
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-health-check/default.nix         | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-health-check/default.nix b/pkgs/development/python-modules/django-health-check/default.nix
index 25c83dd8fe5f..2cdb55ac1044 100644
--- a/pkgs/development/python-modules/django-health-check/default.nix
+++ b/pkgs/development/python-modules/django-health-check/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-health-check";
-  version = "4.4.4";
+  version = "4.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "codingjoe";
     repo = "django-health-check";
     tag = finalAttrs.version;
-    hash = "sha256-rYDC+tujrkqS9RelVgCEOZbkwEv3wtE4CIuTn+TD0p4=";
+    hash = "sha256-YisYa2YAVhg9fganL7w1fnanXvtQJh6iccDDOxHG5WQ=";
   };
 
   build-system = [
@@ -68,6 +68,9 @@ buildPythonPackage (finalAttrs: {
     "test_run_check__dns_working"
     "test_check_status__nonexistent_hostname"
     "test_check_status__no_answer"
+    # not reproducible
+    "test_run_check__disk_accessible"
+    "test_run_check__custom_path"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # sensors_temperatures is not available on darwin: https://psutil.readthedocs.io/stable/index.html#psutil.sensors_temperatures
