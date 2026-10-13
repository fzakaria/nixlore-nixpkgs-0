From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gitlabform: init at 6.2.4
Date: Tue, 13 Oct 2026 22:36:37 +0000
Message-ID: <573811.patch.4d210ac682cc@nixpkgs.nixlore.dev>
In-Reply-To: <573811@nixpkgs.nixlore.dev>
References: <573811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573811/commits/4d210ac682cc4fa250ed358232c2354de1480df5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlabform/package.nix | 66 ++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitlabform/package.nix

diff --git a/pkgs/by-name/gi/gitlabform/package.nix b/pkgs/by-name/gi/gitlabform/package.nix
new file mode 100644
index 000000000000..8d515275ab01
--- /dev/null
+++ b/pkgs/by-name/gi/gitlabform/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+  yamlpath,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "gitlabform";
+  version = "6.2.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gitlabform";
+    repo = "gitlabform";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dld97rLe5ADkYAuAIGFsDs12ffs+bxj23EZkgnW3TzM=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'requires = ["hatchling==1.32.4"]' 'requires = ["hatchling"]'
+  '';
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  pythonRelaxDeps = true;
+
+  dependencies =
+    with python3Packages;
+    [
+      certifi
+      cli-ui
+      gql
+      jinja2
+      luddite
+      markupsafe
+      mergedeep
+      packaging
+      python-gitlab
+      requests
+      rich
+      ruamel-yaml
+      yamlpath
+    ]
+    ++ python3Packages.python-gitlab.optional-dependencies.graphql;
+
+  pythonImportsCheck = [
+    "gitlabform"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Specialized configuration as a code tool for GitLab";
+    homepage = "https://github.com/gitlabform/gitlabform";
+    changelog = "https://github.com/gitlabform/gitlabform/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "gitlabform";
+  };
+})
