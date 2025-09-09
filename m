From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.locust-cloud: init at 1.26.3
Date: Tue, 09 Sep 2025 03:42:02 +0000
Message-ID: <441374.patch.0d54c60268b8@nixpkgs.nixlore.dev>
In-Reply-To: <441374@nixpkgs.nixlore.dev>
References: <441374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441374/commits/0d54c60268b8fe05a2d5b145ebe2c1d86b3ceb31
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://www.locust.cloud/
Upstream: https://github.com/locustio/locust
---
 .../python-modules/locust-cloud/default.nix   | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/locust-cloud/default.nix

diff --git a/pkgs/development/python-modules/locust-cloud/default.nix b/pkgs/development/python-modules/locust-cloud/default.nix
new file mode 100644
index 000000000000..c93dd8d8443b
--- /dev/null
+++ b/pkgs/development/python-modules/locust-cloud/default.nix
@@ -0,0 +1,49 @@
+{
+  buildPythonPackage,
+  configargparse,
+  fetchFromGitHub,
+  gevent,
+  hatch-vcs,
+  hatchling,
+  lib,
+  platformdirs,
+  python-engineio,
+  python-socketio,
+  requests,
+  tomli,
+}:
+
+buildPythonPackage rec {
+  pname = "locust-cloud";
+  version = "1.26.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "locustcloud";
+    repo = "locust-cloud";
+    tag = version;
+    hash = "sha256-gOlCxu6f3+T3tmAIolze7K/+aViqO8DjuooXqEELUvs=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    configargparse
+    gevent
+    platformdirs
+    python-engineio
+    python-socketio
+    requests
+    tomli
+  ];
+
+  meta = {
+    description = "Hosted version of Locust to run distributed load tests";
+    homepage = "https://www.locust.cloud/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ magicquark ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81523a7049d6..6c3953e1aa76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8728,6 +8728,8 @@ self: super: with self; {
 
   locust = callPackage ../development/python-modules/locust { };
 
+  locust-cloud = callPackage ../development/python-modules/locust-cloud { };
+
   log-symbols = callPackage ../development/python-modules/log-symbols { };
 
   logassert = callPackage ../development/python-modules/logassert { };
