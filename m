From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.google-cloud-iam: disable bulk update
Date: Wed, 24 Sep 2025 18:30:10 +0000
Message-ID: <445858.patch.6d5e7f20d8b6@nixpkgs.nixlore.dev>
In-Reply-To: <445858@nixpkgs.nixlore.dev>
References: <445858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445858/commits/6d5e7f20d8b6552a40aa002b9e07ca2e87e56218
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-iam/default.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-iam/default.nix b/pkgs/development/python-modules/google-cloud-iam/default.nix
index a9f77a1c8582..a519eee42309 100644
--- a/pkgs/development/python-modules/google-cloud-iam/default.nix
+++ b/pkgs/development/python-modules/google-cloud-iam/default.nix
@@ -57,8 +57,12 @@ buildPythonPackage rec {
     "google.cloud.iam_credentials_v1"
   ];
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "google-cloud-iam-v";
+  passthru = {
+    # bulk updater selects wrong tag
+    skipBulkUpdate = true;
+    updateScript = gitUpdater {
+      rev-prefix = "google-cloud-iam-v";
+    };
   };
 
   meta = {
