From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.openai: relax hatchling pin
Date: Mon, 16 Nov 2026 20:54:22 +0000
Message-ID: <589169.patch.1d649ea7f5f2@nixpkgs.nixlore.dev>
In-Reply-To: <589169@nixpkgs.nixlore.dev>
References: <589169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589169/commits/1d649ea7f5f279c4aa9dc49bf1cfd0a5cf3fe37f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openai/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index 81c620595302..91063f8f97a4 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -52,7 +52,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail "hatchling==1.27.0" "hatchling"
+    sed -i -E 's/hatchling[><=!~]+[0-9a-zA-Z.*,-]+/hatchling/g' pyproject.toml
     substituteInPlace tests/test_uv_workflows.py --replace-fail "/bin/bash" "${lib.getExe bash}"
   '';
 
