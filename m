From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python31{3,4}.pkgs.retry-requests: init at 2.0.0-unstable-2023-05-28
Date: Mon, 02 Mar 2026 20:19:32 +0000
Message-ID: <495939.patch.03e33869af84@nixpkgs.nixlore.dev>
In-Reply-To: <495939@nixpkgs.nixlore.dev>
References: <495939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495939/commits/03e33869af8464abc4c56aee56148e950d56affb
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/retry-requests/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/retry-requests/default.nix

diff --git a/pkgs/development/python-modules/retry-requests/default.nix b/pkgs/development/python-modules/retry-requests/default.nix
new file mode 100644
index 000000000000..efcfa6767460
--- /dev/null
+++ b/pkgs/development/python-modules/retry-requests/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  # dependencies
+  urllib3,
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "retry-requests";
+  version = "2.0.0-unstable-2023-05-28";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bustawin";
+    repo = "retry-requests";
+    rev = "543ceaf451df8268717eb929372439a4e48cff66";
+    hash = "sha256-MbvxHH+fdB4JGLEuZ5SclBUrw04JxzR5zdX/EyaMEnU=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'setup_requires=["pytest-runner"],' ""
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    urllib3
+  ];
+
+  pythonImportsCheck = [ "retry_requests" ];
+
+  meta = {
+    description = "A Python library that makes HTTP requests with retry by using requests package";
+    homepage = "https://github.com/bustawin/retry-requests";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ robertjakub ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 097e84c7d506..9158a366023b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16675,6 +16675,8 @@ self: super: with self; {
 
   retry-decorator = callPackage ../development/python-modules/retry-decorator { };
 
+  retry-requests = callPackage ../development/python-modules/retry-requests { };
+
   retry2 = callPackage ../development/python-modules/retry2 { };
 
   retryhttp = callPackage ../development/python-modules/retryhttp { };
