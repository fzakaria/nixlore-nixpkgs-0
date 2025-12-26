From: "Cameron" <cameron@specter.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.groupie: init at 0.2.1
Date: Fri, 26 Dec 2025 15:36:50 +0000
Message-ID: <474368.patch.6189f5c26631@nixpkgs.nixlore.dev>
In-Reply-To: <474368@nixpkgs.nixlore.dev>
References: <474368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474368/commits/6189f5c266316ddd0a200015cb0c998c7f81ad14
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/groupie/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/groupie/default.nix

diff --git a/pkgs/development/python-modules/groupie/default.nix b/pkgs/development/python-modules/groupie/default.nix
new file mode 100644
index 000000000000..c6567ff1e7ab
--- /dev/null
+++ b/pkgs/development/python-modules/groupie/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  hatchling,
+  hatch-vcs,
+}:
+
+buildPythonPackage rec {
+  pname = "groupie";
+  version = "0.2.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "mawildoer";
+    repo = "${pname}";
+    rev = "v${version}";
+    hash = "sha256-vLtm3P3qhJspokygYUu6e/BmtgqjMIO6wvP7ewu4ya8=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  pythonImportsCheck = [ "groupie" ];
+
+  meta = {
+    description = "Exception group utilities for exceptional code";
+    homepage = "https://github.com/mawildoer/groupie";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ seedart ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 981127be3815..0b98aff37ce9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6561,6 +6561,8 @@ self: super: with self; {
 
   groq = callPackage ../development/python-modules/groq { };
 
+  groupie = callPackage ../development/python-modules/groupie { };
+
   growattserver = callPackage ../development/python-modules/growattserver { };
 
   grpc-google-iam-v1 = callPackage ../development/python-modules/grpc-google-iam-v1 { };
