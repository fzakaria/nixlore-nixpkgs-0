From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python3Packages.stable-baselines3-contrib: init at 2.9.0
Date: Thu, 09 Jul 2026 18:39:07 +0000
Message-ID: <540082.patch.a5943deec29c@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082/commits/a5943deec29ca0c69bb7fdbe3e94184360248bde
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../stable-baselines3-contrib/default.nix     | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/stable-baselines3-contrib/default.nix

diff --git a/pkgs/development/python-modules/stable-baselines3-contrib/default.nix b/pkgs/development/python-modules/stable-baselines3-contrib/default.nix
new file mode 100644
index 000000000000..b52e89ec0310
--- /dev/null
+++ b/pkgs/development/python-modules/stable-baselines3-contrib/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  stable-baselines3,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "stable-baselines3-contrib";
+  version = "2.9.0";
+  src = fetchFromGitHub {
+    owner = "Stable-Baselines-Team";
+    repo = "stable-baselines3-contrib";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HAaZKnplXSFfh42zQG1QUsKrMu7JFsWhhpP4r814RA0=";
+  };
+  pyproject = true;
+  dependencies = [ stable-baselines3 ];
+  dontCheckPythonMetadata = true; # https://github.com/Stable-Baselines-Team/stable-baselines3-contrib/blob/075bd5be8d43848b0f0cd3bc8a32f6892d0d58fb/setup.py#L66
+  meta = {
+    description = "Contrib package for Stable-Baselines3 - Experimental reinforcement learning (RL) code";
+    homepage = "https://sb3-contrib.readthedocs.io";
+    changelog = "https://stable-baselines3.readthedocs.io/en/master/misc/changelog.html";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ n0099 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 84ba6d4b3bc5..d2c4b8219677 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20313,6 +20313,8 @@ self: super: with self; {
 
   stable-baselines3 = callPackage ../development/python-modules/stable-baselines3 { };
 
+  stable-baselines3-contrib = callPackage ../development/python-modules/stable-baselines3-contrib { };
+
   stac-valid = callPackage ../development/python-modules/stac-valid { };
 
   stack-data = callPackage ../development/python-modules/stack-data { };
