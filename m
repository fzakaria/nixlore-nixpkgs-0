From: "Lila Hummel" <lilahummel@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] pynentry: init at 0.1.7
Date: Mon, 23 Feb 2026 15:08:00 +0000
Message-ID: <493357.patch.648be0eceff5@nixpkgs.nixlore.dev>
In-Reply-To: <493357@nixpkgs.nixlore.dev>
References: <493357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493357/commits/648be0eceff5679f508966e5a25badc7375bcd9c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynentry/default.nix       | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynentry/default.nix

diff --git a/pkgs/development/python-modules/pynentry/default.nix b/pkgs/development/python-modules/pynentry/default.nix
new file mode 100644
index 000000000000..cea16b224ee5
--- /dev/null
+++ b/pkgs/development/python-modules/pynentry/default.nix
@@ -0,0 +1,36 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pinentry-curses,
+  setuptools,
+}:
+
+buildPythonPackage {
+  pname = "pynentry";
+  version = "0.1.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Laharah";
+    repo = "pynentry";
+    rev = "54a484b36b8ac16c0ae51fe436844d5a056ec3c9";
+    hash = "sha256-bbuAI0IB3cTIfaCCrq0g93geRLUsxaahHWuU3bBtHII";
+  };
+
+  build-system = [ setuptools ];
+
+  postPatch = ''
+    substituteInPlace pynentry.py \
+      --replace-fail 'executable="pinentry"' 'executable="${lib.getExe pinentry-curses}"'
+  '';
+
+  pythonImportsCheck = [ "pynentry" ];
+
+  meta = {
+    description = "Wrapper for pinentry for python";
+    homepage = "https://github.com/Laharah/pynentry";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ lilahummel ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb6a3121815c..c411ce73fe13 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14125,6 +14125,8 @@ self: super: with self; {
 
   pynello = callPackage ../development/python-modules/pynello { };
 
+  pynentry = callPackage ../development/python-modules/pynentry { };
+
   pynest2d = callPackage ../development/python-modules/pynest2d { };
 
   pynetbox = callPackage ../development/python-modules/pynetbox { };
