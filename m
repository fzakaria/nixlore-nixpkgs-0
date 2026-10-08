From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pbar: fix build
Date: Thu, 08 Oct 2026 20:25:36 +0000
Message-ID: <571863.patch.6acd7d218044@nixpkgs.nixlore.dev>
In-Reply-To: <571863@nixpkgs.nixlore.dev>
References: <571863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571863/commits/6acd7d2180447776137e1908ba1bc784f28eff74
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The distribution is called PBar2 on PyPI, so pythonMetadataCheckPhase could
not find metadata for `pbar`. Use the actual distribution name as pname.

Assisted-by: claude-opus-5-5
---
 pkgs/development/python-modules/pbar/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pbar/default.nix b/pkgs/development/python-modules/pbar/default.nix
index 4cb1afe1c369..99bf51ddb320 100644
--- a/pkgs/development/python-modules/pbar/default.nix
+++ b/pkgs/development/python-modules/pbar/default.nix
@@ -6,7 +6,7 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  pname = "pbar";
+  pname = "pbar2";
   version = "2.2.1";
   pyproject = true;
 
