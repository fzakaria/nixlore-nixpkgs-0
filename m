From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mne: remove pytestFlag + typo
Date: Tue, 16 Jun 2026 19:55:00 +0000
Message-ID: <532437.patch.1b9a6da53080@nixpkgs.nixlore.dev>
In-Reply-To: <532437@nixpkgs.nixlore.dev>
References: <532437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532437/commits/1b9a6da5308093176671da1b169f4e627f23822c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/mne/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mne/default.nix b/pkgs/development/python-modules/mne/default.nix
index c1efad30c8fb..7a767a48fd63 100644
--- a/pkgs/development/python-modules/mne/default.nix
+++ b/pkgs/development/python-modules/mne/default.nix
@@ -32,6 +32,8 @@ buildPythonPackage rec {
   version = "1.12.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "mne-tools";
     repo = "mne-python";
@@ -99,11 +101,6 @@ buildPythonPackage rec {
     "test_sys_info_basic"
   ];
 
-  pytestFlag = [
-    # removes 700k lines from pytest log, remove this when scipy is at v1.17.0
-    "--disable-warnings"
-  ];
-
   disabledTestMarks = [
     "slowtest"
     "ultraslowtest"
