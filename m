From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] python3Packages.langchain-huggingface: relax huggingface-hub dependency
Date: Thu, 01 Oct 2026 08:54:57 +0000
Message-ID: <568954.patch.7de9a212a497@nixpkgs.nixlore.dev>
In-Reply-To: <568954@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954/commits/7de9a212a497bda6cd9c76ca48096a2f38ac5ce4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/langchain-huggingface/default.nix          | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-huggingface/default.nix b/pkgs/development/python-modules/langchain-huggingface/default.nix
index 8d8bd5fb1c43..8fbc76bdc0de 100644
--- a/pkgs/development/python-modules/langchain-huggingface/default.nix
+++ b/pkgs/development/python-modules/langchain-huggingface/default.nix
@@ -48,6 +48,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ hatchling ];
 
+  pythonRelaxDeps = [
+    # Upper bound dropped upstream: https://github.com/langchain-ai/langchain/pull/41407
+    "huggingface-hub"
+  ];
   dependencies = [
     huggingface-hub
     langchain-core
