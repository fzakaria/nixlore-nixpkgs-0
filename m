From: "John Rodewald" <jnrodewald99@gmail.coM>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.audio-offset-finder: init at 0.5.5
Date: Sun, 07 Jun 2026 08:22:12 +0000
Message-ID: <529063.patch.05b240d06330@nixpkgs.nixlore.dev>
In-Reply-To: <529063@nixpkgs.nixlore.dev>
References: <529063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529063/commits/05b240d063303a1feae2ae66f109a2891143053c
X-GitHub-Login: john-rodewald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/audio-offset-finder/package.nix        | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/au/audio-offset-finder/package.nix

diff --git a/pkgs/by-name/au/audio-offset-finder/package.nix b/pkgs/by-name/au/audio-offset-finder/package.nix
new file mode 100644
index 000000000000..66b6a3a4a08c
--- /dev/null
+++ b/pkgs/by-name/au/audio-offset-finder/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "audio-offset-finder";
+  version = "0.5.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bbc";
+    repo = "audio-offset-finder";
+    tag = "v${version}";
+    hash = "sha256-XIjRqm6EvQ9qp1xdMHk+6jtN5b8VwkcjoXDtXs7JvOY";
+  };
+
+  pythonRelaxDeps = [ "numpy" ];
+
+  dependencies = with python3Packages; [
+    librosa
+    matplotlib
+    numpy
+    scipy
+  ];
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  meta = with lib; {
+    description = "Find the offset of an audio file within another audio file";
+    license = licenses.apsl20;
+    homepage = "https://github.com/bbc/audio-offset-finder";
+    maintainers = with maintainers; [ john-rodewald ];
+    mainProgram = "audio-offset-finder";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62029174486c..2bf48d255fb0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1587,6 +1587,8 @@ self: super: with self; {
 
   audible = callPackage ../development/python-modules/audible { };
 
+  audio-offset-finder = callPackage ../development/python-modules/audio-offset-finder { };
+
   audio-hotplug = callPackage ../development/python-modules/audio-hotplug { };
 
   audioop-lts =
