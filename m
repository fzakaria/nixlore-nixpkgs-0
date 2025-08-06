From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph-checkpoint: disable failing test due to bad float comparison
Date: Wed, 06 Aug 2025 17:45:23 +0000
Message-ID: <431513.patch.30256edd6761@nixpkgs.nixlore.dev>
In-Reply-To: <431513@nixpkgs.nixlore.dev>
References: <431513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431513/commits/30256edd67616862422ecf3bcf30542ef01ea363
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langgraph-checkpoint/default.nix         | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/langgraph-checkpoint/default.nix b/pkgs/development/python-modules/langgraph-checkpoint/default.nix
index 8c0f1a10c7cb..d6518940027a 100644
--- a/pkgs/development/python-modules/langgraph-checkpoint/default.nix
+++ b/pkgs/development/python-modules/langgraph-checkpoint/default.nix
@@ -57,6 +57,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # assert 1.0000000000000004 == 1.0000000000000002
+    # https://github.com/langchain-ai/langgraph/issues/5845
+    "test_embed_with_path"
+  ];
+
   passthru.updateScript = gitUpdater {
     rev-prefix = "checkpoint==";
   };
