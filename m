From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/30] treewide: disable python bulk updater for monorepo livekit/python-sdks
Date: Fri, 18 Sep 2026 19:12:04 +0000
Message-ID: <564691.patch.6a55a01fff58@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/6a55a01fff58f4c200b75588a21faf5e1c7dfe0b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/livekit-api/default.nix     | 6 +++++-
 .../development/python-modules/livekit-protocol/default.nix | 6 +++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/livekit-api/default.nix b/pkgs/development/python-modules/livekit-api/default.nix
index be2c9cac49a0..fa3cc65dcfa2 100644
--- a/pkgs/development/python-modules/livekit-api/default.nix
+++ b/pkgs/development/python-modules/livekit-api/default.nix
@@ -44,7 +44,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "livekit" ];
 
-  passthru.updateScript = gitUpdater { rev-prefix = "api-v"; };
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = gitUpdater { rev-prefix = "api-v"; };
+  };
 
   meta = {
     changelog = "https://github.com/livekit/python-sdks/releases/tag/${src.tag}";
diff --git a/pkgs/development/python-modules/livekit-protocol/default.nix b/pkgs/development/python-modules/livekit-protocol/default.nix
index 85517f6f9aa0..a752f7eadb0e 100644
--- a/pkgs/development/python-modules/livekit-protocol/default.nix
+++ b/pkgs/development/python-modules/livekit-protocol/default.nix
@@ -33,7 +33,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "livekit" ];
 
-  passthru.updateScript = gitUpdater { rev-prefix = "protocol-v"; };
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = gitUpdater { rev-prefix = "protocol-v"; };
+  };
 
   meta = {
     description = "LiveKit real-time and server SDKs for Python";
