From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-kas: init at 18.6.3
Date: Tue, 13 Jan 2026 12:19:43 +0000
Message-ID: <479658.patch.88df4c466445@nixpkgs.nixlore.dev>
In-Reply-To: <479658@nixpkgs.nixlore.dev>
References: <479658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479658/commits/88df4c466445fce998e7c0945005684e7cabc7f5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f2b1f5dbd2042634caceef268b351f25969a1112)
---
 pkgs/by-name/gi/gitlab-kas/package.nix | 46 ++++++++++++++++++++++++++
 pkgs/by-name/gi/gitlab/data.json       |  1 +
 pkgs/by-name/gi/gitlab/update.py       | 11 ++++++
 3 files changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitlab-kas/package.nix

diff --git a/pkgs/by-name/gi/gitlab-kas/package.nix b/pkgs/by-name/gi/gitlab-kas/package.nix
new file mode 100644
index 000000000000..9caad6f4c653
--- /dev/null
+++ b/pkgs/by-name/gi/gitlab-kas/package.nix
@@ -0,0 +1,46 @@
+{
+  buildGoModule,
+  lib,
+  fetchFromGitLab,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gitlab-kas";
+  version = "18.6.3";
+
+  # nixpkgs-update: no auto update
+  src = fetchFromGitLab {
+    owner = "gitlab-org";
+    repo = "cluster-integration/gitlab-agent";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-crKzUQ+51hRgQsICES4tULyrRFw+hjWN9jz+lxYjtew=";
+  };
+
+  vendorHash = "sha256-SSxQH45CVg1v8PKkbU046bAZsZOOPN5U7Cm81n82uRA=";
+  subPackages = [ "./cmd/kas" ];
+
+  ldflags =
+    let
+      goPkgPath = "gitlab.com/gitlab-org/cluster-integration/gitlab-agent/v${lib.versions.major finalAttrs.version}";
+    in
+    [
+      "-X ${goPkgPath}/internal/cmd.Version=${finalAttrs.version}"
+      "-X ${goPkgPath}/internal/cmd.GitRef=v${finalAttrs.version}"
+    ];
+
+  nativeInstallCheckHooks = [
+    versionCheckHook
+  ];
+
+  meta = {
+    description = "Kubernetes Agent (Gitlab side)";
+    mainProgram = "kas";
+    homepage = "https://gitlab.com/gitlab-org/cluster-integration/gitlab-agent";
+    changelog = "https://gitlab.com/gitlab-org/cluster-integration/gitlab-agent/-/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.leona
+    ];
+  };
+})
diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
index ed9203338fc2..6e808c67355e 100644
--- a/pkgs/by-name/gi/gitlab/data.json
+++ b/pkgs/by-name/gi/gitlab/data.json
@@ -8,6 +8,7 @@
   "rev": "v18.6.3-ee",
   "passthru": {
     "GITALY_SERVER_VERSION": "18.6.3",
+    "GITLAB_KAS_VERSION": "18.6.3",
     "GITLAB_PAGES_VERSION": "18.6.3",
     "GITLAB_SHELL_VERSION": "14.45.3",
     "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.10.1",
diff --git a/pkgs/by-name/gi/gitlab/update.py b/pkgs/by-name/gi/gitlab/update.py
index 063aa30abb58..7440493f65ab 100755
--- a/pkgs/by-name/gi/gitlab/update.py
+++ b/pkgs/by-name/gi/gitlab/update.py
@@ -101,6 +101,7 @@ class GitLabRepo:
             v: self.get_file(v, rev).strip()
             for v in [
                 "GITALY_SERVER_VERSION",
+                "GITLAB_KAS_VERSION",
                 "GITLAB_PAGES_VERSION",
                 "GITLAB_SHELL_VERSION",
                 "GITLAB_ELASTICSEARCH_INDEXER_VERSION",
@@ -273,6 +274,15 @@ def update_gitlab_pages():
     _call_nix_update("gitlab-pages", gitlab_pages_version)
 
 
+@cli.command("update-gitlab-kas")
+def update_gitlab_kas():
+    """Update gitlab-kas"""
+    logger.info("Updating gitlab-kas")
+    data = _get_data_json()
+    gitlab_kas_version = data["passthru"]["GITLAB_KAS_VERSION"]
+    _call_nix_update("gitlab-kas", gitlab_kas_version)
+
+
 def get_container_registry_version() -> str:
     """Returns the version attribute of gitlab-container-registry"""
     return subprocess.check_output(
@@ -405,6 +415,7 @@ def commit_gitlab(old_version: str, new_version: str, new_rev: str) -> None:
             "pkgs/by-name/gi/gitlab",
             "pkgs/by-name/gi/gitaly",
             "pkgs/by-name/gi/gitlab-elasticsearch-indexer",
+            "pkgs/by-name/gi/gitlab-kas",
             "pkgs/by-name/gi/gitlab-pages",
         ],
         cwd=NIXPKGS_PATH,
