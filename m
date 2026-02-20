From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fing-agent-api: init at 1.0.3
Date: Fri, 20 Feb 2026 07:41:19 +0000
Message-ID: <492390.patch.756c068c8214@nixpkgs.nixlore.dev>
In-Reply-To: <492390@nixpkgs.nixlore.dev>
References: <492390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492390/commits/756c068c821476d0620de57fd4b4dc64924d9bec
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fing-agent-api/default.nix | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/fing-agent-api/default.nix

diff --git a/pkgs/development/python-modules/fing-agent-api/default.nix b/pkgs/development/python-modules/fing-agent-api/default.nix
new file mode 100644
index 000000000000..87f76998a570
--- /dev/null
+++ b/pkgs/development/python-modules/fing-agent-api/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  httpx,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fing-agent-api";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fingltd";
+    repo = "fing-agent-pyapi";
+    tag = finalAttrs.version;
+    hash = "sha256-tkFTkWYvWw/x2k+jT6lu/Takacm6aDX4hn8thnGZf5g=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ httpx ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "fing_agent_api" ];
+
+  meta = {
+    changelog = "https://github.com/fingltd/fing-agent-pyapi/releases/tag/${finalAttrs.version}";
+    description = "Python library for interacting with the Fingbox local APIs";
+    homepage = "https://github.com/fingltd/fing-agent-pyapi";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02c47a319fb8..13f094a754f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5458,6 +5458,8 @@ self: super: with self; {
 
   finetuning-scheduler = callPackage ../development/python-modules/finetuning-scheduler { };
 
+  fing-agent-api = callPackage ../development/python-modules/fing-agent-api { };
+
   fingerprints = callPackage ../development/python-modules/fingerprints { };
 
   finitude = callPackage ../development/python-modules/finitude { };
