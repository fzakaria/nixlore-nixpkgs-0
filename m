From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nhl-api-py: init at 3.7.1
Date: Tue, 20 Oct 2026 05:32:35 +0000
Message-ID: <576245.patch.4a37a30891d1@nixpkgs.nixlore.dev>
In-Reply-To: <576245@nixpkgs.nixlore.dev>
References: <576245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576245/commits/4a37a30891d1e39dae6dd846afc7510274cc3640
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 .../python-modules/nhl-api-py/default.nix     | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/nhl-api-py/default.nix

diff --git a/pkgs/development/python-modules/nhl-api-py/default.nix b/pkgs/development/python-modules/nhl-api-py/default.nix
new file mode 100644
index 000000000000..f4a1b435f1ba
--- /dev/null
+++ b/pkgs/development/python-modules/nhl-api-py/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  poetry-core,
+  httpx,
+
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "nhl-api-py";
+  version = "3.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "coreyjs";
+    repo = "nhl-api-py";
+    tag = finalAttrs.version;
+    hash = "sha256-P2AQWPMuuzaE3k/xKnyR33kyLUaW8+h6lm1M8Wm8lyA=";
+  };
+
+  build-system = [ poetry-core ];
+  dependencies = [ httpx ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Wrapper for NHL API: EDGE statistics, scores, schedules and more";
+    homepage = "https://github.com/coreyjs/nhl-api-py";
+    changelog = "https://github.com/coreyjs/nhl-api-py/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.ryand56 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 42a99e50f7e2..b9b4c0d6f051 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12168,6 +12168,8 @@ self: super: with self; {
 
   nhc = callPackage ../development/python-modules/nhc { };
 
+  nhl-api-py = callPackage ../development/python-modules/nhl-api-py { };
+
   niaaml = callPackage ../development/python-modules/niaaml { };
 
   niaarm = callPackage ../development/python-modules/niaarm { };
