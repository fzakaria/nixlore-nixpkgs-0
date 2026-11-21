From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.recurring-ical-events: relax python-dateutil constraint
Date: Sat, 21 Nov 2026 22:08:08 +0000
Message-ID: <591501.patch.7ade62cbc30d@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/7ade62cbc30de20777770033bb6af016c8da7ef9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/recurring-ical-events/default.nix           | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/recurring-ical-events/default.nix b/pkgs/development/python-modules/recurring-ical-events/default.nix
index 5d2696e2e781..a5ea16712250 100644
--- a/pkgs/development/python-modules/recurring-ical-events/default.nix
+++ b/pkgs/development/python-modules/recurring-ical-events/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  git,
   hatch-vcs,
   hatchling,
   icalendar,
@@ -44,6 +43,8 @@ buildPythonPackage rec {
     x-wr-timezone
   ];
 
+  pythonRelaxDeps = [ "python-dateutil" ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytz
