From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.uhid: init at 0-unstable-2021-04-08
Date: Fri, 29 May 2026 01:09:21 +0000
Message-ID: <525407.patch.5395f3ed7063@nixpkgs.nixlore.dev>
In-Reply-To: <525407@nixpkgs.nixlore.dev>
References: <525407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525407/commits/5395f3ed7063a8450c613ff9bab2a499b66dc1f3
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uhid/default.nix           | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/uhid/default.nix

diff --git a/pkgs/development/python-modules/uhid/default.nix b/pkgs/development/python-modules/uhid/default.nix
new file mode 100644
index 000000000000..242bf96e898e
--- /dev/null
+++ b/pkgs/development/python-modules/uhid/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  nix-update-script,
+}:
+
+buildPythonPackage {
+  pname = "uhid";
+  version = "0-unstable-2021-04-08";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FFY00";
+    repo = "python-uhid";
+    rev = "99f459aef3934a146d1954ae372b1a107b1f34eb";
+    hash = "sha256-QTTlSYaDciWc9I/MUvR9YJ9z4oxHeN/PLJ3rcJhRd/w=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "uhid" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Pure Python typed Linux UHID wrapper";
+    homepage = "https://github.com/FFY00/python-uhid";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3692876325cf..6e18ae29640d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21922,6 +21922,8 @@ self: super: with self; {
 
   uhi = callPackage ../development/python-modules/uhi { };
 
+  uhid = callPackage ../development/python-modules/uhid { };
+
   uhooapi = callPackage ../development/python-modules/uhooapi { };
 
   uiprotect = callPackage ../development/python-modules/uiprotect { };
