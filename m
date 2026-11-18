From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/41] python3Packages.langchain-google-genai: relax overly-tight pins
Date: Wed, 18 Nov 2026 23:30:10 +0000
Message-ID: <590152.patch.0ccf9c7fa107@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/0ccf9c7fa10773669876cb2be5d35fcce12c682e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-google-genai/default.nix       | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-google-genai/default.nix b/pkgs/development/python-modules/langchain-google-genai/default.nix
index 19fc8e2ce2c9..96a38f633186 100644
--- a/pkgs/development/python-modules/langchain-google-genai/default.nix
+++ b/pkgs/development/python-modules/langchain-google-genai/default.nix
@@ -43,6 +43,12 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ hatchling ];
 
+  # Relax overly-tight pins
+  pythonRelaxDeps = [
+    "google-genai"
+    "langchain-core"
+  ];
+
   dependencies = [
     filetype
     google-api-core
