From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/53] python3Packages.langchain-classic: 1.0.0-unstable-2025-11-11 -> 1.0.1
Date: Thu, 01 Jan 2026 17:54:37 +0000
Message-ID: <475972.patch.8e2c645ef46d@nixpkgs.nixlore.dev>
In-Reply-To: <475972@nixpkgs.nixlore.dev>
References: <475972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475972/commits/8e2c645ef46d6069f340523034d6556e94ac7803
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CHANGELOG: https://github.com/langchain-ai/langchain/releases/tag/langchain-classic%3D%3D1.0.1
(cherry picked from commit a9282c6bced2612ac926dee3beb69a659477bec2)
---
 .../python-modules/langchain-classic/default.nix         | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
index 2e8574b00ea0..55b1d910d58f 100644
--- a/pkgs/development/python-modules/langchain-classic/default.nix
+++ b/pkgs/development/python-modules/langchain-classic/default.nix
@@ -42,15 +42,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-classic";
-  version = "1.0.0-unstable-2025-11-11";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
-    # no tagged releases avaialble
-    rev = "3dfea96ec1d2dac4e506d287860ee943c183c9f1";
-    hash = "sha256-U3UllSSa4tFz+nXAP6aNoYceU/xCPbwKSP2F2et+qgQ=";
+    tag = "langchain-classic==${version}";
+    hash = "sha256-4DlKOxt5OoPm38szMEJpw6gDl247eRsx4LZpofUKpUk=";
   };
 
   sourceRoot = "${src.name}/libs/langchain";
@@ -106,7 +105,7 @@ buildPythonPackage rec {
     "test_socket_disabled"
   ];
 
-  # Bulk updater selects wrong tag (there is no tag for this yet)
+  # Bulk updater selects wrong tag
   passthru = {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
