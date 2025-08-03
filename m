From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.openai-agents: 0.0.13 -> 0.2.3
Date: Sun, 03 Aug 2025 14:40:12 +0000
Message-ID: <430657.patch.002f1f0d603f@nixpkgs.nixlore.dev>
In-Reply-To: <430657@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657/commits/002f1f0d603fba5072f9bc6733ca8116ca7552cc
X-GitHub-Login: fcodes0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got rid of nix-update-script, since it didn't seem to be doing anything?
---
 .../python-modules/openai-agents/default.nix         | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/openai-agents/default.nix b/pkgs/development/python-modules/openai-agents/default.nix
index 2babf44d6a9d..a4de7640d1bb 100644
--- a/pkgs/development/python-modules/openai-agents/default.nix
+++ b/pkgs/development/python-modules/openai-agents/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  nix-update-script,
   buildPythonPackage,
   fetchPypi,
   hatchling,
@@ -15,20 +14,15 @@
 
 buildPythonPackage rec {
   pname = "openai-agents";
-  version = "0.0.13";
+  version = "0.2.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "openai_agents";
-    hash = "sha256-a4AxXnXAa1MCxfKtui+eo4RflGFdrtRwa/uHF0D1YaU=";
+    hash = "sha256-ldStGUxcDPGkADjLcB7ujs2q92mNh7sT48LFz/gMS00=";
   };
 
-  # OpenAI 1.76.0 seems to not build currently
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail "openai>=1.76.0" "openai"
-  '';
-
   build-system = [
     hatchling
   ];
@@ -47,8 +41,6 @@ buildPythonPackage rec {
     "agents"
   ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     changelog = "https://github.com/openai/openai-agents-python/releases/tag/${version}";
     homepage = "https://github.com/openai/openai-agents-python";
