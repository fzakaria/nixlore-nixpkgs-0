From: "ryan" <ryanmoodie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.spacetrack: init at 1.4.0
Date: Thu, 23 Jul 2026 21:02:39 +0000
Message-ID: <545028.patch.fde747b5a459@nixpkgs.nixlore.dev>
In-Reply-To: <545028@nixpkgs.nixlore.dev>
References: <545028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545028/commits/fde747b5a459974347d4da8408abe8baecc21c94
X-GitHub-Login: eidoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spacetrack/default.nix     | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/spacetrack/default.nix

diff --git a/pkgs/development/python-modules/spacetrack/default.nix b/pkgs/development/python-modules/spacetrack/default.nix
new file mode 100644
index 000000000000..af36de1a0f7a
--- /dev/null
+++ b/pkgs/development/python-modules/spacetrack/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+  wheel,
+
+  # dependencies
+  filelock,
+  httpx,
+  logbook,
+  outcome,
+  platformdirs,
+  represent,
+  rush,
+  sniffio,
+}:
+
+buildPythonPackage (finalAttrs: {
+
+  pname = "spacetrack";
+
+  version = "1.4.0";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-/ktUw97eBJag7MQDkhFIGiWuT70O/15UGQRB8NRDTHQ=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    filelock
+    httpx
+    logbook
+    outcome
+    platformdirs
+    represent
+    rush
+    sniffio
+  ];
+
+  meta = {
+    changelog = "https://spacetrack.readthedocs.io/en/stable/changelog.html";
+    description = "Python libary for querying the space-track.org API";
+    homepage = "https://spacetrack.readthedocs.io/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eidoom ];
+  };
+
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f22f483105c6..15d557eab075 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19011,6 +19011,8 @@ self: super: with self; {
 
   soxr = callPackage ../development/python-modules/soxr { libsoxr = pkgs.soxr; };
 
+  spacetrack = callPackage ../development/python-modules/spacetrack { };
+
   spacy = callPackage ../development/python-modules/spacy { };
 
   spacy-alignments = callPackage ../development/python-modules/spacy-alignments { };
