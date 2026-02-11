From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.agent-client-protocol: 0.7.1 -> 0.8.0
Date: Wed, 11 Feb 2026 20:37:01 +0000
Message-ID: <489527.patch.d774e1ee4ad5@nixpkgs.nixlore.dev>
In-Reply-To: <489527@nixpkgs.nixlore.dev>
References: <489527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489527/commits/d774e1ee4ad5b3d695024673c488c75d019cb04f
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../agent-client-protocol/default.nix              | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/agent-client-protocol/default.nix b/pkgs/development/python-modules/agent-client-protocol/default.nix
index 647eed219ba2..f4f50b6ecd9e 100644
--- a/pkgs/development/python-modules/agent-client-protocol/default.nix
+++ b/pkgs/development/python-modules/agent-client-protocol/default.nix
@@ -17,16 +17,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "agent-client-protocol";
-  version = "0.7.1";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "python-sdk";
-    tag = version;
-    hash = "sha256-pUOs6TUc0qmY+/AWTtm5kKouHKL8cLMhJ+nZT4r+6sI=";
+    tag = finalAttrs.version;
+    hash = "sha256-MFfHr0bPBSMxb6HMndbrw/Aidd8TXUKwFam6+TroXkI=";
   };
 
   build-system = [
@@ -56,11 +56,13 @@ buildPythonPackage rec {
     "test_spawn_agent_process_roundtrip"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Python SDK for ACP clients and agents";
     homepage = "https://github.com/agentclientprotocol/python-sdk";
-    changelog = "https://github.com/agentclientprotocol/python-sdk/releases/tag/${src.tag}";
+    changelog = "https://github.com/agentclientprotocol/python-sdk/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
