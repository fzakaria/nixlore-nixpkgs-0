From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.baseline: modernize
Date: Sat, 06 Jun 2026 08:06:12 +0000
Message-ID: <528697.patch.c8685a3dab5e@nixpkgs.nixlore.dev>
In-Reply-To: <528697@nixpkgs.nixlore.dev>
References: <528697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528697/commits/c8685a3dab5e4ede9a136a7ad44e8d65e0fc53cd
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/baseline/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/baseline/default.nix b/pkgs/development/python-modules/baseline/default.nix
index 8a47d5b6b544..218888366bae 100644
--- a/pkgs/development/python-modules/baseline/default.nix
+++ b/pkgs/development/python-modules/baseline/default.nix
@@ -11,19 +11,24 @@ buildPythonPackage {
   pname = "baseline";
   version = "1.2.1";
   pyproject = true;
+
+  __structuredAttrs = true;
+
   disabled = !isPy3k;
 
   src = fetchFromGitHub {
     owner = "dmgass";
     repo = "baseline";
     rev = "95a0b71806ed16310eb0f27bc48aa5e21f731423";
-    sha256 = "0qjg46ipyfjflvjqzqr5p7iylwwqn2mhhrq952d01vi8wvfds10d";
+    hash = "sha256-DQTd3OYo7gCaKAlnCKuwmHPq47kl44/lpk46f6MhT2I=";
   };
 
   build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pythonImportsCheck = [ "baseline" ];
+
   meta = {
     description = "Easy String Baseline";
     mainProgram = "baseline";
