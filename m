From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mistralai: init at 1.9.11
Date: Sat, 13 Dec 2025 00:23:30 +0000
Message-ID: <470305.patch.ce6874a084bc@nixpkgs.nixlore.dev>
In-Reply-To: <470305@nixpkgs.nixlore.dev>
References: <470305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470305/commits/ce6874a084bc63e3603f3c28a72e6997d40439e3
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: William Phetsinorath <william.phetsinorath@shikanime.studio>
Change-Id: I2617c16050098c675a7d1cbe29194a326a6a6964
---
 .../python-modules/mistralai/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/mistralai/default.nix

diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
new file mode 100644
index 000000000000..bc0c654ea322
--- /dev/null
+++ b/pkgs/development/python-modules/mistralai/default.nix
@@ -0,0 +1,52 @@
+{
+  buildPythonPackage,
+  eval-type-backport,
+  fetchFromGitHub,
+  httpx,
+  invoke,
+  lib,
+  orjson,
+  poetry-core,
+  pydantic,
+  python-dateutil,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "mistralai";
+  version = "1.9.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mistralai";
+    repo = "client-python";
+    rev = "v${version}";
+    sha256 = "sha256-34+HK4kTY1fcNWqiEJ/j5CA3xynO9DO3TCblndAJmmg=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "README-PYPI.md" "README.md"
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    eval-type-backport
+    httpx
+    invoke
+    orjson
+    pydantic
+    python-dateutil
+    pyyaml
+  ];
+
+  meta = with lib; {
+    description = "The Mistral AI Python client";
+    homepage = "https://github.com/mistralai/client-python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shikanime ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 83d34f66c275..55175c414609 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18678,6 +18678,8 @@ self: super: with self; {
 
   textual-slider = callPackage ../development/python-modules/textual-slider { };
 
+  textual-speedups = callPackage ../development/python-modules/textual-speedups { };
+
   textual-textarea = callPackage ../development/python-modules/textual-textarea { };
 
   textual-universal-directorytree =
